import 'package:google_mlkit_entity_extraction/google_mlkit_entity_extraction.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart'; // Import for Ref
import 'package:flutter/foundation.dart'; // Import for debugPrint
import 'package:ledger_zero/providers.dart'; // Import for categoriesStreamProvider etc.
import 'package:ledger_zero/data/local_db.dart'; // ignore: unused_import // Import for Category, Account, PaymentApp models

/// A service responsible for Natural Language Processing (NLP), primarily for
/// extracting entities from text input.
///
/// This service utilizes Google ML Kit for general entity extraction (e.g., money, datetime)
/// and performs custom keyword spotting to identify application-specific entities
/// like categories, accounts, and payment apps from the user's spoken text.
class NlpService {
  final _entityExtractor = EntityExtractor(language: EntityExtractorLanguage.english);

  /// Extracts relevant entities from the given [text] input.
  ///
  /// It first uses Google ML Kit to identify common entities like money and datetime.
  /// Then, it performs keyword spotting against existing categories, accounts,
  /// and payment apps (fetched via Riverpod [ref]) to find application-specific matches.
  ///
  /// [text] The input string from which to extract entities.
  /// [ref] A [Ref] to access other Riverpod providers (e.g., for categories data).
  ///
  /// Returns a [Future] that completes with a [Map<String, dynamic>] containing
  /// the extracted entities. Keys include 'amount', 'datetime', 'categoryId',
  /// 'categoryName', 'accountId', 'accountName', 'paymentAppId', 'paymentAppName'.
  Future<Map<String, dynamic>> extractEntities(String text, Ref ref) async {
    debugPrint('NlpService: Extracting entities for text: "$text"');
    final entities = await _entityExtractor.annotateText(text);
    final extractedData = <String, dynamic>{};

    debugPrint('NlpService: Raw entities from ML Kit: $entities');

    for (final entity in entities) {
      for (final detailedEntity in entity.entities) {
        switch (detailedEntity.type) {
          case EntityType.money:
            if (!extractedData.containsKey('amount')) {
              // Extract the exact text segment that was identified as money
              // Use byte offsets if needed, but `text.substring` uses codepoints.
              // Google ML Kit Entity Extraction returns `start` and `end` as unicode code points usually.
              // Let's try to use the substring directly.
              // Wait, detailedEntity doesn't have start/end? The parent `entity` does?
              // Let's check `Annotation` structure. `Annotation` has `entities` list and no start/end.
              // Wait, `Annotation` DOES NOT have start/end directly exposed in the Flutter plugin wrapper?
              // Let's look at the `Annotation` definition or `EntityAnnotation`.
              // Actually, `Annotation` contains `text` which is the substring!
              // So `entity` in the loop `for (final entity in entities)` is an `EntityAnnotation`.
              // `EntityAnnotation` has a `text` property which is the substring.
              
              final entityText = entity.text;
              debugPrint('NlpService: Money entity found. Text: "$entityText", RawValue: "${detailedEntity.rawValue}"');

              // Extract digits and optional decimal point from the *actual text*
              final match = RegExp(r'(\d+(\.\d+)?)').firstMatch(entityText);
              if (match != null) {
                extractedData['amount'] = match.group(0);
              } else {
                 // Fallback to rawValue if the text substring doesn't work (though rawValue was the issue)
                 // But if rawValue is "MoneyEntity{...}" then we definitely shouldn't use it.
                 // Let's try a stricter regex on rawValue just in case it is a number
                 final rawMatch = RegExp(r'^(\d+(\.\d+)?)$').firstMatch(detailedEntity.rawValue);
                 if (rawMatch != null) {
                    extractedData['amount'] = rawMatch.group(0);
                 }
              }
            }
            break;
          case EntityType.dateTime:
            if (!extractedData.containsKey('datetime') && detailedEntity is DateTimeEntity) {
              extractedData['datetime'] = detailedEntity.timestamp;
            }
            break;
          default:
            break;
        }
      }
    }

    // Detect Payment Mode
    final lowerText = text.toLowerCase();
    if (lowerText.contains('upi')) {
      extractedData['paymentMode'] = 'upi';
    } else if (lowerText.contains('card') || lowerText.contains('debit') || lowerText.contains('credit')) {
      extractedData['paymentMode'] = 'card';
    } else if (lowerText.contains('cash')) {
      extractedData['paymentMode'] = 'cash';
    } else if (lowerText.contains('bank transfer') || lowerText.contains('net banking')) {
      extractedData['paymentMode'] = 'bank_transfer';
    }

    // Detect Transaction Type (Context)
    if (lowerText.contains('spent') || lowerText.contains('paid') || lowerText.contains('expense') || lowerText.contains('bought')) {
      extractedData['type'] = 'expense';
    } else if (lowerText.contains('received') || lowerText.contains('income') || lowerText.contains('got') || lowerText.contains('salary')) {
      extractedData['type'] = 'income';
    }

    // Keyword spotting for categories
    final categoriesAsync = ref.read(categoriesStreamProvider);
    categoriesAsync.whenOrNull(data: (categories) {
      for (final category in categories) {
        if (RegExp(r'\b' + RegExp.escape(category.name) + r'\b', caseSensitive: false).hasMatch(text)) {
          extractedData['categoryId'] = category.uuid;
          extractedData['categoryName'] = category.name;
          break; // Take the first match
        }
      }
    });

    // Keyword spotting for accounts
    final accountsAsync = ref.read(accountsStreamProvider);
    accountsAsync.whenOrNull(data: (accounts) {
      for (final account in accounts) {
        if (RegExp(r'\b' + RegExp.escape(account.name) + r'\b', caseSensitive: false).hasMatch(text)) {
          extractedData['accountId'] = account.uuid;
          extractedData['accountName'] = account.name;
          break; // Take the first match
        }
      }
    });

    // Keyword spotting for payment apps
    final paymentAppsAsync = ref.read(paymentAppsStreamProvider);
    paymentAppsAsync.whenOrNull(data: (paymentApps) {
      for (final app in paymentApps) {
        if (RegExp(r'\b' + RegExp.escape(app.name) + r'\b', caseSensitive: false).hasMatch(text)) {
          extractedData['paymentAppId'] = app.uuid;
          extractedData['paymentAppName'] = app.name;
          break; // Take the first match
        }
      }
    });

    // Fallback amount extraction if ML Kit misses it (e.g. "Rupees 200", "Rs. 200", "200rs")
    if (!extractedData.containsKey('amount')) {
      // Matches "Rs.", "Rs", "Rupees" optionally followed by space, then number (int or float)
      // Or number followed by "Rs", "Rupees"
      final amountRegex = RegExp(r'(?:(?:Rs\.?|Rupees)\s*(\d+(?:\.\d{1,2})?)|(\d+(?:\.\d{1,2})?)\s*(?:Rs\.?|Rupees))', caseSensitive: false);
      final match = amountRegex.firstMatch(text);
      if (match != null) {
        final amountStr = match.group(1) ?? match.group(2);
        if (amountStr != null) {
          extractedData['amount'] = amountStr;
        }
      } else {
        // Also try just finding a standalone number if no currency symbol is found, but be careful about false positives (dates, etc.)
        // Only if we have a "spend" or "expense" keyword maybe? For now let's stick to explicit currency or let user enter manually.
        // Actually, user said "Rupees 200", so the regex above should catch it.
      }
    }
    
    debugPrint('NlpService: Final extractedData: $extractedData');
    return extractedData;
  }

  /// Disposes of the resources used by the entity extractor.
  void dispose() {
    _entityExtractor.close();
  }
}
