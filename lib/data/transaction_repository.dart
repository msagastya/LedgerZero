import 'dart:convert';
import 'package:ledger_zero/data/local_db.dart';
import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ledger_zero/providers/dashboard_provider.dart';
import 'package:ledger_zero/providers.dart'; 

class TransactionRepository {
  final AppDatabase db;
  final Ref ref;
  final Uuid _uuid = const Uuid();
  
  TransactionRepository(this.db, this.ref);

  Future<void> addTransaction({
    String? uuid, // Optional UUID
    required double amount,
    required String type,
    String? description,
    required String categoryId,
    required String accountId,
    String? paymentAppId,
    String? partyId,
    Map<String, dynamic>? paymentDetails,
    Map<String, dynamic>? beneficiaryDetails,
    DateTime? timestamp,
    String status = 'success', // Default to success
  }) async {
    await db.transaction(() async {
      await db.into(db.transactions).insert(TransactionsCompanion.insert(
        uuid: uuid ?? _uuid.v4(), // Use provided UUID or generate new
        amount: amount,
        type: type,
        description: Value(description),
        timestamp: timestamp ?? DateTime.now(),
        categoryId: categoryId,
        accountId: accountId,
        paymentAppId: Value(paymentAppId),
        partyId: Value(partyId),
        paymentDetails: Value(paymentDetails != null ? jsonEncode(paymentDetails) : null),
        beneficiaryDetails: Value(beneficiaryDetails != null ? jsonEncode(beneficiaryDetails) : null),
        status: Value(status),
      ));

      // Update Account Balance ONLY if success
      if (status == 'success') {
        await _processBalanceUpdate(type, amount, accountId, paymentDetails);
      }
    });
    
    ref.invalidate(dashboardDataProvider);
    ref.invalidate(accountsStreamProvider);
  }

  Future<void> updateTransactionStatus(String uuid, String newStatus) async {
    await db.transaction(() async {
      final txn = await (db.select(db.transactions)..where((t) => t.uuid.equals(uuid))).getSingleOrNull();
      if (txn == null) return;

      if (txn.status == 'pending' && newStatus == 'success') {
        // Confirming a draft -> Update Balance
        Map<String, dynamic>? paymentDetails;
        if (txn.paymentDetails != null) {
           try { paymentDetails = jsonDecode(txn.paymentDetails!); } catch (_) {}
        }
        await _processBalanceUpdate(txn.type, txn.amount, txn.accountId, paymentDetails);
      }

      await (db.update(db.transactions)..where((t) => t.uuid.equals(uuid))).write(
        TransactionsCompanion(status: Value(newStatus))
      );
    });
    ref.invalidate(dashboardDataProvider);
    ref.invalidate(accountsStreamProvider);
  }

  Future<void> _processBalanceUpdate(String type, double amount, String accountId, Map<String, dynamic>? paymentDetails) async {
      if (type == 'transfer') {
        final fromAccountId = accountId;
        final toAccountId = paymentDetails?['toAccount'] as String?;
        
        if (fromAccountId.isNotEmpty) {
          await _updateAccountBalance(fromAccountId, -amount);
        }
        if (toAccountId != null && toAccountId.isNotEmpty) {
          await _updateAccountBalance(toAccountId, amount);
        }
      } else {
        final factor = type == 'income' ? 1 : -1;
        if (accountId.isNotEmpty) {
          await _updateAccountBalance(accountId, amount * factor);
        }
      }
  }

  Future<void> deleteTransaction(String uuid) async {
    await db.transaction(() async {
      final txn = await (db.select(db.transactions)..where((t) => t.uuid.equals(uuid))).getSingleOrNull();
      if (txn == null) return;

      // Reverse Balance Update ONLY if it was success
      if (txn.status == 'success') {
        double amount = txn.amount;
        String type = txn.type;
        String accountId = txn.accountId;
        
        if (type == 'transfer') {
          Map<String, dynamic> details = {};
          if (txn.paymentDetails != null) {
             try { details = jsonDecode(txn.paymentDetails!); } catch (_) {}
          }
          final toAccountId = details['toAccount'] as String?;
          
          if (accountId.isNotEmpty) {
            await _updateAccountBalance(accountId, amount); 
          }
          if (toAccountId != null && toAccountId.isNotEmpty) {
            await _updateAccountBalance(toAccountId, -amount); 
          }
        } else {
          final factor = type == 'income' ? -1 : 1; 
          if (accountId.isNotEmpty) {
            await _updateAccountBalance(accountId, amount * factor);
          }
        }
      }

      await (db.delete(db.transactions)..where((tbl) => tbl.uuid.equals(uuid))).go();
    });
    
    ref.invalidate(dashboardDataProvider);
    ref.invalidate(accountsStreamProvider);
  }

  Future<void> _updateAccountBalance(String accountId, double amountDelta) async {
    final account = await (db.select(db.accounts)..where((t) => t.uuid.equals(accountId))).getSingleOrNull();
    if (account != null) {
      final newBalance = account.balance + amountDelta;
      await (db.update(db.accounts)..where((t) => t.uuid.equals(accountId))).write(
        AccountsCompanion(balance: Value(newBalance)),
      );
    }
  }

  Stream<List<TransactionWithDetails>> watchAllTransactionsWithDetails(TransactionFilter filter) {
    final query = db.select(db.transactions).join([
      leftOuterJoin(db.categories, db.categories.uuid.equalsExp(db.transactions.categoryId)),
      leftOuterJoin(db.accounts, db.accounts.uuid.equalsExp(db.transactions.accountId)),
      leftOuterJoin(db.paymentApps, db.paymentApps.uuid.equalsExp(db.transactions.paymentAppId)),
      leftOuterJoin(db.parties, db.parties.uuid.equalsExp(db.transactions.partyId)),
    ]);

    // Only show 'success' in main list, OR handle drafted in UI separately?
    // For now, let's show ALL, but UI can filter or style pending differently.
    // Actually, Dashboard usually shows only 'success'.
    // We'll assume this watcher is for "All Transactions" page which should ideally show history.
    // Drafts should be separate.
    // Let's add a filter for status. Defaults to 'success' if not specified? 
    // No, the database queries in local_db.dart (summary, trend) explicitly filter for 'success'.
    // This stream is for the LIST. Let's show 'success' by default.
    query.where(db.transactions.status.equals('success'));

    if (filter.categoryIds != null && filter.categoryIds!.isNotEmpty) {
      query.where(db.transactions.categoryId.isIn(filter.categoryIds!));
    }
    if (filter.accountIds != null && filter.accountIds!.isNotEmpty) {
      query.where(db.transactions.accountId.isIn(filter.accountIds!));
    }
    if (filter.dateRange != null) {
      query.where(db.transactions.timestamp.isBetween(
        Constant(filter.dateRange!.start), 
        Constant(filter.dateRange!.end)
      ));
    }
    if (filter.payee != null && filter.payee!.isNotEmpty) {
      query.where(db.transactions.payee.contains(filter.payee!));
    }
    
    query.orderBy([OrderingTerm.desc(db.transactions.timestamp)]);

    return query.watch().map((rows) {
      return rows.map((row) {
        return TransactionWithDetails(
          transaction: row.readTable(db.transactions),
          category: row.readTableOrNull(db.categories),
          account: row.readTableOrNull(db.accounts),
          paymentApp: row.readTableOrNull(db.paymentApps),
          party: row.readTableOrNull(db.parties),
        );
      }).toList();
    });
  }
  
  Stream<List<TransactionWithDetails>> watchPendingTransactions() {
    final query = db.select(db.transactions).join([
      leftOuterJoin(db.categories, db.categories.uuid.equalsExp(db.transactions.categoryId)),
      leftOuterJoin(db.accounts, db.accounts.uuid.equalsExp(db.transactions.accountId)),
      leftOuterJoin(db.paymentApps, db.paymentApps.uuid.equalsExp(db.transactions.paymentAppId)),
    ]);
    
    query.where(db.transactions.status.equals('pending'));
    query.orderBy([OrderingTerm.desc(db.transactions.timestamp)]); // Newest drafts first

    return query.watch().map((rows) {
      return rows.map((row) {
        return TransactionWithDetails(
          transaction: row.readTable(db.transactions),
          category: row.readTableOrNull(db.categories),
          account: row.readTableOrNull(db.accounts),
          paymentApp: row.readTableOrNull(db.paymentApps),
          party: null,
        );
      }).toList();
    });
  }

  Future<List<TransactionWithDetails>> getAllTransactionsForExport() async {
    final query = db.select(db.transactions).join([
      leftOuterJoin(db.categories, db.categories.uuid.equalsExp(db.transactions.categoryId)),
      leftOuterJoin(db.accounts, db.accounts.uuid.equalsExp(db.transactions.accountId)),
      leftOuterJoin(db.paymentApps, db.paymentApps.uuid.equalsExp(db.transactions.paymentAppId)),
      leftOuterJoin(db.parties, db.parties.uuid.equalsExp(db.transactions.partyId)),
    ]);
    
    query.where(db.transactions.status.equals('success'));
    query.orderBy([OrderingTerm.desc(db.transactions.timestamp)]);

    final rows = await query.get();
    return rows.map((row) {
      return TransactionWithDetails(
        transaction: row.readTable(db.transactions),
        category: row.readTableOrNull(db.categories),
        account: row.readTableOrNull(db.accounts),
        paymentApp: row.readTableOrNull(db.paymentApps),
        party: row.readTableOrNull(db.parties),
      );
    }).toList();
  }
}
