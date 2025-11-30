import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'package:flutter/material.dart' as material;

part 'local_db.g.dart';

// ---------- ENUMS ----------
enum AccountType { bank, card, wallet, cash }
enum InvestmentType { stock, mutualFund, fd, rd, sip, other }
enum LiabilityType { loan, emi, insurance, other }

// ---------- Tables ----------

class Categories extends Table {
  TextColumn get uuid => text()();
  TextColumn get name => text()();
  TextColumn get parentId => text().nullable()();
  TextColumn get icon => text().nullable()();
  TextColumn get type => text()(); 
  IntColumn get displayOrder => integer().withDefault(const Constant(0))();
  RealColumn get budgetLimit => real().nullable()(); 
  @override
  Set<Column> get primaryKey => {uuid};
}

class Accounts extends Table {
  TextColumn get uuid => text()();
  TextColumn get name => text()(); 
  IntColumn get accountType => intEnum<AccountType>()();
  RealColumn get balance => real().withDefault(const Constant(0.0))();
  RealColumn get creditLimit => real().nullable()(); 
  TextColumn get accountNumber => text().nullable()(); 
  TextColumn get bankName => text().nullable()(); 
  TextColumn get cardNetwork => text().nullable()(); 
  DateTimeColumn get expiryDate => dateTime().nullable()(); 
  BoolColumn get isUpiEnabled => boolean().withDefault(const Constant(false))();
  
  @override
  Set<Column> get primaryKey => {uuid};
}

class Investments extends Table {
  TextColumn get uuid => text()();
  TextColumn get name => text()();
  IntColumn get investmentType => intEnum<InvestmentType>()();
  TextColumn get linkedAccountId => text().nullable().references(Accounts, #uuid)();
  RealColumn get initialAmount => real().nullable()();
  RealColumn get currentValue => real().nullable()();
  RealColumn get interestRate => real().nullable()();
  IntColumn get tenureDays => integer().nullable()();
  DateTimeColumn get startDate => dateTime().nullable()();
  BoolColumn get isSIP => boolean().withDefault(const Constant(false))();
  @override
  Set<Column> get primaryKey => {uuid};
}

class Liabilities extends Table {
  TextColumn get uuid => text()();
  TextColumn get name => text()();
  IntColumn get liabilityType => intEnum<LiabilityType>()();
  TextColumn get linkedAccountId => text().nullable().references(Accounts, #uuid)(); 
  RealColumn get principalAmount => real().nullable()();
  RealColumn get interestRate => real().nullable()(); 
  IntColumn get tenureMonths => integer().nullable()();
  IntColumn get tenureDays => integer().nullable()();
  RealColumn get emiAmount => real().nullable()();
  RealColumn get processingFee => real().nullable()();
  RealColumn get gstOnProcessingFee => real().nullable()();
  RealColumn get gstOnInterest => real().nullable()(); 
  DateTimeColumn get startDate => dateTime().nullable()();
  @override
  Set<Column> get primaryKey => {uuid};
}

class PaymentApps extends Table {
  TextColumn get uuid => text()();
  TextColumn get name => text()();
  TextColumn get icon => text().nullable()(); 
  @override
  Set<Column> get primaryKey => {uuid};
}

class Parties extends Table {
  TextColumn get uuid => text()();
  TextColumn get name => text()();
  TextColumn get phone => text().nullable()();
  TextColumn get source => text().withDefault(const Constant('manual'))();
  @override
  Set<Column> get primaryKey => {uuid};
}

class BankEntities extends Table {
  TextColumn get uuid => text()();
  TextColumn get name => text()();
  TextColumn get senderIdPattern => text()(); 
  BoolColumn get isEnabled => boolean().withDefault(const Constant(false))();
  TextColumn get linkedAccountId => text().nullable().references(Accounts, #uuid)(); 
  @override
  Set<Column> get primaryKey => {uuid};
}

class Transactions extends Table {
  TextColumn get uuid => text()();
  RealColumn get amount => real()();
  TextColumn get type => text()(); 
  TextColumn get description => text().nullable()();
  DateTimeColumn get timestamp => dateTime()();
  TextColumn get categoryId => text().references(Categories, #uuid)();
  TextColumn get accountId => text().references(Accounts, #uuid)(); 
  TextColumn get paymentAppId => text().nullable().references(PaymentApps, #uuid)();
  TextColumn get partyId => text().references(Parties, #uuid).nullable()();
  TextColumn get paymentDetails => text().nullable()();
  TextColumn get beneficiaryDetails => text().nullable()();
  BoolColumn get isRecurring => boolean().withDefault(const Constant(false))(); 
  TextColumn get payee => text().nullable()();
  TextColumn get frequency => text().nullable()(); 
  DateTimeColumn get nextDueDate => dateTime().nullable()(); 
  BoolColumn get reminderEnabled => boolean().withDefault(const Constant(false))(); 
  TextColumn get reminderTime => text().nullable()(); 
  TextColumn get status => text().withDefault(const Constant('success'))(); // success, pending, failed
  @override
  Set<Column> get primaryKey => {uuid};
}

@DriftDatabase(tables: [Categories, Accounts, Investments, Liabilities, PaymentApps, Parties, Transactions, BankEntities])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 13;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
      await initializeDefaultData();
    },
    onUpgrade: (m, from, to) async {
      if (from < 2) {
        await m.deleteTable('transactions');
        await m.deleteTable('parties');
        await m.deleteTable('categories');
        await m.deleteTable('payment_modes');
        await m.createAll();
        await initializeDefaultData();
      }
      if (from < 9) {
        await m.addColumn(categories, categories.budgetLimit);
        await m.addColumn(transactions, transactions.isRecurring);
      }
      if (from < 10) {
        await m.addColumn(transactions, transactions.payee);
      }
      if (from < 11) {
        await m.addColumn(transactions, transactions.frequency);
        await m.addColumn(transactions, transactions.nextDueDate);
        await m.addColumn(transactions, transactions.reminderEnabled);
        await m.addColumn(transactions, transactions.reminderTime);
      }
      if (from < 12) {
        await m.addColumn(liabilities, liabilities.processingFee);
        await m.addColumn(liabilities, liabilities.gstOnProcessingFee);
        await m.addColumn(liabilities, liabilities.gstOnInterest);
      }
      if (from < 13) {
        await m.addColumn(transactions, transactions.status);
      }
    },
  );

  Future<void> initializeDefaultData() async {
    final catCount = (await select(categories).get()).length;
    if (catCount == 0) {
      await batch((batch) {
        batch.insertAll(categories, [
          CategoriesCompanion.insert(uuid: 'cat_fuel', name: 'Fuel', type: 'expense', icon: const Value(null), displayOrder: const Value(0)),
          CategoriesCompanion.insert(uuid: 'cat_food', name: 'Food', type: 'expense', icon: const Value(null), displayOrder: const Value(1)),
          CategoriesCompanion.insert(uuid: 'cat_groceries', name: 'Groceries', type: 'expense', icon: const Value(null), displayOrder: const Value(2)),
          CategoriesCompanion.insert(uuid: 'cat_rent', name: 'Rent', type: 'expense', icon: const Value(null), displayOrder: const Value(3)),
          CategoriesCompanion.insert(uuid: 'cat_salary', name: 'Salary', type: 'income', icon: const Value(null), displayOrder: const Value(4)),
          CategoriesCompanion.insert(uuid: 'cat_shopping', name: 'Shopping', type: 'expense', icon: const Value(null), displayOrder: const Value(5)),
          CategoriesCompanion.insert(uuid: 'cat_bills', name: 'Bills', type: 'expense', icon: const Value(null), displayOrder: const Value(6)),
          CategoriesCompanion.insert(uuid: 'cat_entertainment', name: 'Entertainment', type: 'expense', icon: const Value(null), displayOrder: const Value(7)),
        ]);
      });
    }
    
    final bankCount = (await select(bankEntities).get()).length;
    if (bankCount == 0) {
      await batch((batch) {
        batch.insertAll(bankEntities, [
          BankEntitiesCompanion.insert(uuid: 'bank_bob', name: 'Bank of Baroda', senderIdPattern: r'(BOBSMS|BOBTXN)'),
          BankEntitiesCompanion.insert(uuid: 'bank_hdfc', name: 'HDFC Bank', senderIdPattern: r'HDFCBK'),
          BankEntitiesCompanion.insert(uuid: 'bank_sbi', name: 'SBI', senderIdPattern: r'SBI.*'),
          BankEntitiesCompanion.insert(uuid: 'bank_icici', name: 'ICICI Bank', senderIdPattern: r'ICICIB'),
          BankEntitiesCompanion.insert(uuid: 'bank_axis', name: 'Axis Bank', senderIdPattern: r'AXISBK'),
          BankEntitiesCompanion.insert(uuid: 'bank_kotak', name: 'Kotak Mahindra Bank', senderIdPattern: r'KOTAKB'),
        ]);
      });
    }
  }

  Future<double> totalIncome() async {
    final result = await customSelect(
      'SELECT COALESCE(SUM(amount), 0) as total FROM transactions WHERE type = ? AND status = ?',
      variables: [Variable('income'), Variable('success')],
    ).getSingle();
    return (result.data['total'] as num).toDouble();
  }

  Future<double> totalExpense() async {
    final result = await customSelect(
      'SELECT COALESCE(SUM(amount), 0) as total FROM transactions WHERE type = ? AND status = ?',
      variables: [Variable('expense'), Variable('success')],
    ).getSingle();
    return (result.data['total'] as num).toDouble();
  }

  Future<List<Map<String, dynamic>>> getSpendingByCategory(DateTime start, DateTime end) async {
    final query = select(transactions).join([
      innerJoin(categories, categories.uuid.equalsExp(transactions.categoryId))
    ]);
    query.where(transactions.type.equals('expense') & transactions.status.equals('success') & transactions.timestamp.isBetweenValues(start, end));
    
    final totalAmount = transactions.amount.sum();
    final categoryName = categories.name;
    
    query.addColumns([categoryName, totalAmount]);
    query.groupBy([categoryName]);
    query.orderBy([OrderingTerm.desc(totalAmount)]);
    
    final result = await query.get();
    
    return result.map((row) {
      return {
        'name': row.read(categoryName),
        'total': row.read(totalAmount) ?? 0.0,
      };
    }).toList();
  }

  Future<List<Map<String, dynamic>>> getSpendingTrend(DateTime start, DateTime end) async {
    final query = select(transactions)
      ..where((t) => t.type.equals('expense') & t.status.equals('success') & t.timestamp.isBetweenValues(start, end))
      ..orderBy([(t) => OrderingTerm.asc(t.timestamp)]);
      
    final txns = await query.get();
    
    final Map<DateTime, double> grouped = {};
    for (var t in txns) {
      final date = DateTime(t.timestamp.year, t.timestamp.month, t.timestamp.day);
      grouped[date] = (grouped[date] ?? 0) + t.amount;
    }
    
    return grouped.entries.map((e) => {'date': e.key, 'amount': e.value}).toList();
  }

  Future<List<Map<String, dynamic>>> getTopPayees(DateTime start, DateTime end) async {
    final query = selectOnly(transactions);
    query.where(transactions.type.equals('expense') & transactions.status.equals('success') & transactions.timestamp.isBetweenValues(start, end) & transactions.payee.isNotNull());
    
    final totalAmount = transactions.amount.sum();
    final payeeName = transactions.payee;
    
    query.addColumns([payeeName, totalAmount]);
    query.groupBy([payeeName]);
    query.orderBy([OrderingTerm.desc(totalAmount)]);
    query.limit(5);
    
    final result = await query.get();
    
    return result.map((row) {
      return {
        'payee': row.read(payeeName),
        'total': row.read(totalAmount) ?? 0.0,
      };
    }).toList();
  }

  Future<List<String>> getAllPayees() async {
    final query = selectOnly(transactions, distinct: true);
    query.addColumns([transactions.payee]);
    query.where(transactions.payee.isNotNull());
    query.orderBy([OrderingTerm.asc(transactions.payee)]);
    
    final result = await query.get();
    return result.map((row) => row.read(transactions.payee)!).toList();
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'ledger_zero.sqlite'));
    return NativeDatabase(file, logStatements: true);
  });
}

// ---------- Models ----------

class TransactionWithDetails {
  final Transaction transaction;
  final Category? category;
  final Account? account;
  final PaymentApp? paymentApp;
  final Party? party;

  TransactionWithDetails({
    required this.transaction,
    this.category,
    this.account,
    this.paymentApp,
    this.party,
  });
}

class TransactionSummary {
  final double totalIncome;
  final double totalExpenses;
  final double netBalance;
  final int transactionCount;

  TransactionSummary({
    required this.totalIncome,
    required this.totalExpenses,
    required this.netBalance,
    required this.transactionCount,
  });
}

class DashboardData {
  final TransactionSummary summary;
  final List<Map<String, dynamic>> spendingByCategory;
  final List<TransactionWithDetails> recentTransactions;
  final List<Map<String, dynamic>> spendingTrend;
  final List<Map<String, dynamic>> topPayees;

  DashboardData({
    required this.summary,
    required this.spendingByCategory,
    required this.recentTransactions,
    this.spendingTrend = const [],
    this.topPayees = const [],
  });
}

class TransactionFilter {
  final material.DateTimeRange? dateRange;
  final List<String>? categoryIds;
  final List<String>? accountIds;
  final List<String>? paymentModes;
  final String? payee;
  final double? minAmount;
  final double? maxAmount;

  TransactionFilter({
    this.dateRange,
    this.categoryIds,
    this.accountIds,
    this.paymentModes,
    this.payee,
    this.minAmount,
    this.maxAmount,
  });
  
  TransactionFilter copyWith({
    material.DateTimeRange? dateRange,
    List<String>? categoryIds,
    List<String>? accountIds,
    List<String>? paymentModes,
    String? payee,
    double? minAmount,
    double? maxAmount,
  }) {
    return TransactionFilter(
      dateRange: dateRange ?? this.dateRange,
      categoryIds: categoryIds ?? this.categoryIds,
      accountIds: accountIds ?? this.accountIds,
      paymentModes: paymentModes ?? this.paymentModes,
      payee: payee ?? this.payee,
      minAmount: minAmount ?? this.minAmount,
      maxAmount: maxAmount ?? this.maxAmount,
    );
  }
}
