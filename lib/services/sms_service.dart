import 'package:flutter_sms_inbox/flutter_sms_inbox.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:flutter/foundation.dart';
import 'package:ledger_zero/data/local_db.dart'; 
import 'package:drift/drift.dart'; 

class SmsService {
  final SmsQuery _query = SmsQuery();

  Future<bool> requestPermission() async {
    var status = await Permission.sms.status;
    if (!status.isGranted) {
      status = await Permission.sms.request();
    }
    return status.isGranted;
  }

  Future<List<Map<String, dynamic>>> scanMessages({
    Set<String>? selectedBanks,
    required AppDatabase database, 
  }) async {
    final bool hasPermission = await requestPermission();
    if (!hasPermission) {
      debugPrint("SmsService: SMS permission denied");
      return [];
    }

    final dbBanks = await database.select(database.bankEntities).get();

    final messages = await _query.querySms(
      kinds: [SmsQueryKind.inbox],
      count: 100, 
    );

    List<Map<String, dynamic>> transactions = [];

    for (final message in messages) {
      final sender = message.address ?? '';
      final body = message.body ?? '';

      // Check if sender matches any selected bank
      BankEntity? matchedBank;
      try {
        matchedBank = dbBanks.firstWhere(
          (bank) {
            if (selectedBanks != null && !selectedBanks.contains(bank.name)) {
              return false;
            }
            return RegExp(bank.senderIdPattern, caseSensitive: false).hasMatch(sender);
          },
        );
      } catch (e) {
        matchedBank = null;
      }

      if (matchedBank != null) {
        final parsedData = _parseTransaction(body);
        if (parsedData != null && message.date != null) {
          // De-duplication
          final smsDate = message.date!;
          final amount = parsedData['amount'] as double;
          final start = smsDate.subtract(const Duration(minutes: 10));
          final end = smsDate.add(const Duration(minutes: 10));

          final exists = await (database.select(database.transactions)
            ..where((t) => t.amount.equals(amount) & t.timestamp.isBetweenValues(start, end)))
            .getSingleOrNull();

          if (exists == null) {
             parsedData['bankName'] = matchedBank.name;
             parsedData['linkedAccountId'] = matchedBank.linkedAccountId; 
             parsedData['date'] = smsDate;
             transactions.add(parsedData);
          }
        }
      }
    }
    
    return transactions;
  }

  Map<String, dynamic>? _parseTransaction(String body) {
    final lowerBody = body.toLowerCase();

    // 1. Strict Filtering: Exclude Non-Transactional Messages
    // OTPs / Logins
    if (lowerBody.contains('otp') || lowerBody.contains('one time password') || lowerBody.contains('verification code') || lowerBody.contains('login')) {
      return null;
    }
    // Failures
    if (lowerBody.contains('failed') || lowerBody.contains('declined') || lowerBody.contains('unsuccessful')) {
      return null;
    }
    // Requests (Money requests, not actual flow)
    if (lowerBody.contains('requested') || lowerBody.contains('request received')) {
      return null;
    }
    // Bill Reminders / Upcoming (Critical Fix for HDFC etc.)
    // Exclude if it talks about "due", "upcoming", "statement", "bill generated" WITHOUT saying "paid" or "debited"
    if (lowerBody.contains('upcoming') || 
        lowerBody.contains('bill generated') || 
        lowerBody.contains('statement') || 
        lowerBody.contains('outstanding') ||
        (lowerBody.contains('due') && !lowerBody.contains('paid') && !lowerBody.contains('debited'))) {
      return null;
    }
    
    // Offers / Promos / Limits
    if (lowerBody.contains('offer') || lowerBody.contains('congrats') || lowerBody.contains('limit') || lowerBody.contains('available')) {
       // Allow if it explicitly says "debited" or "spent", otherwise ignore limits
       if (!lowerBody.contains('debited') && !lowerBody.contains('spent') && !lowerBody.contains('credited')) {
         return null;
       }
    }

    // 2. Positive Keyword Check (Must contain at least one action verb)
    final actionKeywords = ['debited', 'credited', 'spent', 'paid', 'sent', 'received', 'withdrawn', 'purchase', 'txn of', 'transfer'];
    if (!actionKeywords.any((word) => lowerBody.contains(word))) {
      // Edge case: "Rs. 500 deducted" or "INR 500 cut"
      if (!lowerBody.contains('deducted') && !lowerBody.contains('cut')) {
         return null; 
      }
    }

    // 3. Parse Amount
    final amountRegex = RegExp(r'(?:(?:Rs\.?|INR)\s*|[\u20B9]\s*)(\d+(?:,\d+)*(?:\.\d{1,2})?)', caseSensitive: false);
    final amountMatch = amountRegex.firstMatch(body);
    
    if (amountMatch == null) return null;

    String amountStr = amountMatch.group(1)!.replaceAll(',', '');
    double amount = double.tryParse(amountStr) ?? 0.0;
    if (amount == 0) return null;

    // 4. Parse Type (Debit/Credit)
    String type = 'expense'; 
    if (RegExp(r'(credited|received|deposited|added)', caseSensitive: false).hasMatch(body)) {
      type = 'income';
    } else if (RegExp(r'(debited|spent|paid|withdrawn|sent|purchase)', caseSensitive: false).hasMatch(body)) {
      type = 'expense';
    }

    // 5. Extract Merchant/Description
    String description = body;
    
    final noisePatterns = [
      r'(SMS BLOCK|BLOCK).*', 
      r'(?:Avail|Avl|Rem|Total)?\s*(?:Bal|Balance|Lmt|Limit)[:\s]*[A-Z0-9,.]+', 
      r'(?:Card|A\/c)\s*(?:No)?[:\s]*XX+[0-9]*', 
      r'(?:is|was)\s+(?:that|this)\s+(?:you|u)\?.*', 
      r'(?:Not|If not)\s+(?:you|u).*', 
      r'Ref\s*[:\s]*[A-Za-z0-9]+', 
      r'UPI\s*Ref\s*[:\s]*[0-9]+', 
      r'Txn\s*[:\s]*[A-Za-z0-9]+', 
      r'\d{2}-\d{2}-\d{2,4}', 
      r'\d{2}:\d{2}(?::\d{2})?',
      r'NEFT', r'IMPS', r'RTGS', r'UPI'
    ];

    for (final pattern in noisePatterns) {
      description = description.replaceAll(RegExp(pattern, caseSensitive: false), '');
    }

    final specificMatch = RegExp(r'(?:at|to|paying|spent on|info:|VP A)\s+([A-Za-z\s\*&@.]{3,}[A-Za-z0-9\s\*&@.]*)(?:\s+(?:on|thru|via|ref|bal)|$|\.)', caseSensitive: false).firstMatch(description);
    
    if (specificMatch != null) {
      description = specificMatch.group(1)?.trim() ?? description;
    } else {
      // Clean common noise
      String clean = description;
      clean = clean.replaceAll(RegExp(r'(?:Rs\.?|INR|[\u20B9])\s*\d+(?:,\d+)*(?:\.\d{1,2})?', caseSensitive: false), ''); 
      clean = clean.replaceAll(RegExp(r'(?:debited|credited|spent|paid|withdrawn|deposited|added|transfer|successful)', caseSensitive: false), ''); 
      clean = clean.replaceAll(RegExp(r'[^\w\s@.]'), ' ').replaceAll(RegExp(r'\s+'), ' ').trim();
      
      if (clean.isNotEmpty && clean.length < description.length) {
         description = clean;
      }
    }
    
    List<String> words = description.split(' ');
    if (words.length > 10) {
      description = words.take(10).join(' ');
    }

    // 6. Detect Payment Mode
    String paymentMode = 'upi'; 
    if (RegExp(r'(card|debit|credit)', caseSensitive: false).hasMatch(body)) {
      paymentMode = 'card';
    } else if (RegExp(r'(net banking|neft|imps|rtgs|fund transfer)', caseSensitive: false).hasMatch(body)) {
      paymentMode = 'bank_transfer';
    } else if (RegExp(r'(upi|vpa|@)', caseSensitive: false).hasMatch(body)) {
      paymentMode = 'upi';
    } else if (RegExp(r'(atm|cash w/d)', caseSensitive: false).hasMatch(body)) {
      paymentMode = 'cash';
    }

    return {
      'amount': amount,
      'type': type,
      'description': description,
      'paymentMode': paymentMode,
      'originalBody': body,
    };
  }
}
