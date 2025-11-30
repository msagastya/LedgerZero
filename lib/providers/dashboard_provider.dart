import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ledger_zero/data/local_db.dart';
import 'package:ledger_zero/providers.dart';
import 'package:ledger_zero/providers/date_range_provider.dart';

final dashboardDataProvider = FutureProvider<DashboardData>((ref) async {
  final db = ref.watch(databaseProvider);
  final dateRange = ref.watch(dateRangeProvider);

  // Fetch all data in parallel
  final summaryFuture = _loadSummary(db, dateRange);
  final spendingFuture = db.getSpendingByCategory(dateRange.start, dateRange.end);
  final trendFuture = db.getSpendingTrend(dateRange.start, dateRange.end);
  final topPayeesFuture = db.getTopPayees(dateRange.start, dateRange.end);
  
  final recentTransactionsFuture = (db.select(db.transactions)
    ..where((tbl) => tbl.status.equals('success'))
    ..orderBy([(tbl) => OrderingTerm.desc(tbl.timestamp)])
    ..limit(5)
  ).join([
    leftOuterJoin(db.categories, db.categories.uuid.equalsExp(db.transactions.categoryId)),
    leftOuterJoin(db.accounts, db.accounts.uuid.equalsExp(db.transactions.accountId)),
    leftOuterJoin(db.paymentApps, db.paymentApps.uuid.equalsExp(db.transactions.paymentAppId)), 
    leftOuterJoin(db.parties, db.parties.uuid.equalsExp(db.transactions.partyId)),
  ]).map((row) => TransactionWithDetails(
    transaction: row.readTable(db.transactions),
    category: row.readTableOrNull(db.categories),
    account: row.readTableOrNull(db.accounts),
    paymentApp: row.readTableOrNull(db.paymentApps),
    party: row.readTableOrNull(db.parties),
  )).get();

  final results = await Future.wait<dynamic>([ // Specify type for Future.wait
    summaryFuture,
    spendingFuture,
    trendFuture,
    topPayeesFuture,
    recentTransactionsFuture,
  ]);

  return DashboardData(
    summary: results[0] as TransactionSummary,
    spendingByCategory: results[1] as List<Map<String, dynamic>>,
    spendingTrend: results[2] as List<Map<String, dynamic>>,
    topPayees: results[3] as List<Map<String, dynamic>>,
    recentTransactions: results[4] as List<TransactionWithDetails>, // Already limited to 5
  );
});

Future<TransactionSummary> _loadSummary(AppDatabase db, DateRange range) async {
  final incomeResult = await db.customSelect(
    'SELECT COALESCE(SUM(amount), 0) as total FROM transactions WHERE type = ? AND status = ? AND timestamp BETWEEN ? AND ?',
    variables: [Variable('income'), Variable('success'), Variable(range.start.millisecondsSinceEpoch), Variable(range.end.millisecondsSinceEpoch)],
  ).getSingle();
  final income = (incomeResult.data['total'] as num).toDouble();

  final expenseResult = await db.customSelect(
    'SELECT COALESCE(SUM(amount), 0) as total FROM transactions WHERE type = ? AND status = ? AND timestamp BETWEEN ? AND ?',
    variables: [Variable('expense'), Variable('success'), Variable(range.start.millisecondsSinceEpoch), Variable(range.end.millisecondsSinceEpoch)],
  ).getSingle();
  final expense = (expenseResult.data['total'] as num).toDouble();

  // Net Balance is ALL TIME for success transactions
  final allIncome = await db.totalIncome(); // This now filters for 'success'
  final allExpense = await db.totalExpense(); // This now filters for 'success'
  final netBalance = allIncome - allExpense;

  final count = await (db.select(db.transactions)..where((tbl) => tbl.status.equals('success'))).get(); 
  
  return TransactionSummary(
    totalIncome: income, 
    totalExpenses: expense, 
    netBalance: netBalance, 
    transactionCount: count.length,
  );
}
