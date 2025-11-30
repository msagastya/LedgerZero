import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ledger_zero/data/local_db.dart';
import 'package:ledger_zero/providers/dashboard_provider.dart';
import 'package:ledger_zero/providers.dart';
import 'package:ledger_zero/data/transaction_repository.dart';
import 'package:ledger_zero/utils/transaction_filter.dart'; // Added import


import 'package:ledger_zero/ui/dashboard.dart';
import 'package:ledger_zero/services/speech_to_text_service.dart'; // Import for Mock
import 'package:mocktail/mocktail.dart'; // For mocking data
import 'dart:async'; // For Completer

// Mock DashboardData to provide controlled data for tests
class MockDashboardData extends Mock implements DashboardData {}

// Mock SpeechToTextService
class MockSpeechToTextService extends SpeechToTextService {
  @override
  SpeechToTextServiceState build() {
    return SpeechToTextServiceState();
  }

  @override
  Future<void> startListening({String? fieldName}) async {}

  @override
  Future<void> stopListening() async {}
  
  @override
  Future<void> cancelListening() async {}
  
  @override
  bool get isAvailable => true;
}

// Mock AppDatabase
class MockAppDatabase extends Mock implements AppDatabase {}

// Mock TransactionRepository
class MockTransactionRepository extends Mock implements TransactionRepository {}

// Mock Selectable (for database queries)
class MockSelectable<T> extends Mock implements Selectable<T> {}

// Mock Query (for database operations)
class MockQuery<T, D> extends Mock implements Query<T, D> {}

// Mock IntoStatement (for insert operations)
class MockIntoStatement<T, D> extends Mock implements IntoStatement<T, D> {}

// Mock UpdateStatement (for update operations)
class MockUpdateStatement<T, D> extends Mock implements UpdateStatement<T, D> {}

// Mock CustomSelectStatement (for custom queries)
class MockCustomSelectStatement extends Mock implements CustomSelectStatement {}



void main() {
  setUpAll(() {
    registerFallbackValue(CustomExpression<bool>(true)); // For any boolean expressions used in .where()
    registerFallbackValue(const Value<int>(1)); // For Value<int>
    registerFallbackValue(DateTimeRange(start: DateTime.now(), end: DateTime.now())); // For DateTimeRange
    registerFallbackValue(TransactionFilter()); // For TransactionFilter
    registerFallbackValue(Stream.value([])); // For mocking watch calls
  });
  group('DashboardScreen Widget Tests', () {
    // Mock data for DashboardData
    final mockSummary = TransactionSummary(
      totalIncome: 15000.0,
      totalExpenses: 5000.0,
      netBalance: 10000.0,
      transactionCount: 25,
    );

    final mockSpendingByCategory = [
      {'name': 'Food', 'total': 3000.0},
      {'name': 'Transport', 'total': 2000.0},
    ];

    final mockRecentTransactions = [
      TransactionWithDetails(
        transaction: Transaction(
            uuid: '1',
            amount: 1000.0,
            type: 'expense',
            timestamp: DateTime.now(),
            description: 'Groceries',
            categoryId: 'cat1',
            accountId: 'acc1',
            isRecurring: false,
            reminderEnabled: false,
            status: 'success'),
        category: Category(
            uuid: 'cat1',
            name: 'Food',
            type: 'expense',
            displayOrder: 0),
        account: Account(
            uuid: 'acc1',
            name: 'Savings',
            accountType: AccountType.bank,
            balance: 50000,
            isUpiEnabled: false),
      ),
      TransactionWithDetails(
        transaction: Transaction(
            uuid: '2',
            amount: 500.0,
            type: 'income',
            timestamp: DateTime.now(),
            description: 'Salary',
            categoryId: 'cat2',
            accountId: 'acc2',
            isRecurring: false,
            reminderEnabled: false,
            status: 'success'),
        category: Category(
            uuid: 'cat2',
            name: 'Work',
            type: 'income',
            displayOrder: 0),
        account: Account(
            uuid: 'acc2',
            name: 'Checking',
            accountType: AccountType.bank,
            balance: 100000,
            isUpiEnabled: false),
      ),
    ];

    testWidgets('DashboardScreen displays loading indicator initially', (WidgetTester tester) async {
      final completer = Completer<DashboardData>();
      
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            dashboardDataProvider.overrideWith((ref) => completer.future),
            speechToTextServiceProvider.overrideWith(() => MockSpeechToTextService()),
          ],
          child: const MaterialApp(
            home: DashboardScreen(),
          ),
        ),
      );

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('DashboardScreen displays error message when data fetching fails', (WidgetTester tester) async {
      final error = Exception('Failed to fetch data');

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            dashboardDataProvider.overrideWith((ref) => Future.error(error)),
            speechToTextServiceProvider.overrideWith(() => MockSpeechToTextService()),
          ],
          child: const MaterialApp(
            home: DashboardScreen(),
          ),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.text('Error: $error'), findsOneWidget);
    });

    testWidgets('DashboardScreen displays dashboard data correctly', (WidgetTester tester) async {
      final mockDashboardData = MockDashboardData();
      when(() => mockDashboardData.summary).thenReturn(mockSummary);
      when(() => mockDashboardData.spendingByCategory).thenReturn(mockSpendingByCategory);
      when(() => mockDashboardData.recentTransactions).thenReturn(mockRecentTransactions);

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            dashboardDataProvider.overrideWith((ref) => mockDashboardData),
            speechToTextServiceProvider.overrideWith(() => MockSpeechToTextService()),
            currencySymbolProvider.overrideWithValue('\$'),
          ],
          child: const MaterialApp(
            home: DashboardScreen(),
          ),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.text('Income'), findsOneWidget);
      expect(find.text('\$15000.00'), findsOneWidget);
      expect(find.text('Expense'), findsOneWidget);
      expect(find.text('\$5000.00'), findsOneWidget);
      expect(find.text('Balance'), findsOneWidget);
      expect(find.text('\$10000.00'), findsOneWidget);
      expect(find.text('Transactions'), findsOneWidget);
      expect(find.text('25'), findsOneWidget);

      await tester.scrollUntilVisible(find.text('Recent Transactions'), 100);
      expect(find.text('Recent Transactions'), findsOneWidget);
      expect(find.text('Groceries'), findsOneWidget);
      expect(find.text('Salary'), findsOneWidget);
    });

    testWidgets('Balance visibility toggles correctly', (WidgetTester tester) async {
      final mockDashboardData = MockDashboardData();
      when(() => mockDashboardData.summary).thenReturn(mockSummary);
      when(() => mockDashboardData.spendingByCategory).thenReturn(mockSpendingByCategory);
      when(() => mockDashboardData.recentTransactions).thenReturn(mockRecentTransactions);

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            dashboardDataProvider.overrideWith((ref) => mockDashboardData),
            speechToTextServiceProvider.overrideWith(() => MockSpeechToTextService()),
            currencySymbolProvider.overrideWithValue('\$'),
          ],
          child: const MaterialApp(
            home: DashboardScreen(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('\$10000.00'), findsOneWidget);

      await tester.tap(find.text('Balance'));
      await tester.pumpAndSettle();
      expect(find.text('****'), findsOneWidget);

      await tester.tap(find.text('Balance'));
      await tester.pumpAndSettle();
      expect(find.text('\$10000.00'), findsOneWidget);
    });

    testWidgets('Tapping View All navigates to AllTransactionsPage', (WidgetTester tester) async {
      final mockDashboardData = MockDashboardData();
      when(() => mockDashboardData.summary).thenReturn(mockSummary);
      when(() => mockDashboardData.spendingByCategory).thenReturn(mockSpendingByCategory);
      when(() => mockDashboardData.recentTransactions).thenReturn(mockRecentTransactions);

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            dashboardDataProvider.overrideWith((ref) => mockDashboardData),
            speechToTextServiceProvider.overrideWith(() => MockSpeechToTextService()),
          ],
          child: MaterialApp(
            home: Builder(
              builder: (BuildContext context) {
                return Navigator(
                  onGenerateRoute: (settings) {
                    return MaterialPageRoute(
                      builder: (context) => const DashboardScreen(),
                      settings: settings,
                    );
                  },
                );
              },
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Use widgetWithText to be specific for TextButton
      final viewAllFinder = find.widgetWithText(TextButton, 'View All');
      await tester.scrollUntilVisible(viewAllFinder, 100);
      await tester.tap(viewAllFinder);
      await tester.pumpAndSettle();

      // Verify page title logic or widget presence
      // Assuming AllTransactionsPage has a title 'All Transactions'
      // We can find it by text if unique, or by type if we exported the class.
      // Since we can't import private classes or if title isn't unique, let's assume text match
      expect(find.text('All Transactions'), findsOneWidget);
    });

    testWidgets('Tapping Add Transaction button navigates to AddTransactionPage', (WidgetTester tester) async {
      final mockDashboardData = MockDashboardData();
      when(() => mockDashboardData.summary).thenReturn(mockSummary);
      when(() => mockDashboardData.spendingByCategory).thenReturn(mockSpendingByCategory);
      when(() => mockDashboardData.recentTransactions).thenReturn(mockRecentTransactions);

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            dashboardDataProvider.overrideWith((ref) => mockDashboardData),
            speechToTextServiceProvider.overrideWith(() => MockSpeechToTextService()),
          ],
          child: MaterialApp(
            home: Builder(
              builder: (BuildContext context) {
                return Navigator(
                  onGenerateRoute: (settings) {
                    return MaterialPageRoute(
                      builder: (context) => const DashboardScreen(),
                      settings: settings,
                    );
                  },
                );
              },
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byIcon(Icons.add));
      await tester.pumpAndSettle();

      expect(find.text('Add Transaction'), findsOneWidget);
    });

    testWidgets('Tapping Manage icon navigates to ManagementPage', (WidgetTester tester) async {
      final mockDashboardData = MockDashboardData();
      when(() => mockDashboardData.summary).thenReturn(mockSummary);
      when(() => mockDashboardData.spendingByCategory).thenReturn(mockSpendingByCategory);
      when(() => mockDashboardData.recentTransactions).thenReturn(mockRecentTransactions);

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            dashboardDataProvider.overrideWith((ref) => mockDashboardData),
            speechToTextServiceProvider.overrideWith(() => MockSpeechToTextService()),
          ],
          child: MaterialApp(
            home: Builder(
              builder: (BuildContext context) {
                return Navigator(
                  onGenerateRoute: (settings) {
                    return MaterialPageRoute(
                      builder: (context) => const DashboardScreen(),
                      settings: settings,
                    );
                  },
                );
              },
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byTooltip('Manage'));
      await tester.pumpAndSettle();

      // Title is 'Manage', not 'Management'
      expect(find.text('Manage'), findsOneWidget);
    });

              testWidgets('Tapping Settings icon navigates to SettingsPage', (WidgetTester tester) async {

                final mockDashboardData = MockDashboardData();

                when(() => mockDashboardData.summary).thenReturn(mockSummary);

                when(() => mockDashboardData.spendingByCategory).thenReturn(mockSpendingByCategory);

                when(() => mockDashboardData.recentTransactions).thenReturn([]); // Ensure no pending transactions

                when(() => mockDashboardData.spendingTrend).thenReturn([]);

                when(() => mockDashboardData.topPayees).thenReturn([]);

          

                await tester.pumpWidget(

                  ProviderScope(

                    overrides: [

                      dashboardDataProvider.overrideWith((ref) => Future.value(mockDashboardData)),

                      speechToTextServiceProvider.overrideWith(() => MockSpeechToTextService()),

                    ],

                    child: MaterialApp(

                      home: Builder(

                        builder: (BuildContext context) {

                          return Navigator(

                            onGenerateRoute: (settings) {

                              return MaterialPageRoute(

                                builder: (context) => const DashboardScreen(),

                                settings: settings,

                              );

                            },

                          );

                        },

                      ),

                    ),

                  ),

                );
      await tester.pumpAndSettle();

      await tester.tap(find.byTooltip('Settings'));
      await tester.pumpAndSettle();

      expect(find.text('Settings'), findsOneWidget);
    });
  });
}