import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ledger_zero/main.dart'; // Import the main app widget
import 'package:local_auth_platform_interface/local_auth_platform_interface.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';
import 'package:mocktail/mocktail.dart';
import 'package:ledger_zero/services/secure_storage_service.dart'; // Import for Mock
import 'package:ledger_zero/providers.dart'; // Added import
import 'package:ledger_zero/providers/dashboard_provider.dart'; // Import dashboardProvider
import 'package:ledger_zero/data/local_db.dart'; // Import DashboardData
import 'package:ledger_zero/data/transaction_repository.dart'; // Import for Mock

// Mock DashboardData to satisfy the provider
class MockDashboardData extends Mock implements DashboardData {}

// Mock LocalAuthPlatform
class MockLocalAuthPlatform extends Mock with MockPlatformInterfaceMixin implements LocalAuthPlatform {}

// Mock SecureStorageService
class MockSecureStorageService extends Mock implements SecureStorageService {}

// Mock TransactionRepository
class MockTransactionRepository extends Mock implements TransactionRepository {}

void main() {
  setUpAll(() {
    registerFallbackValue(''); // For String, if any() is used in readSecureData mock
  });
  group('LedgerZeroApp', () {
    late MockLocalAuthPlatform mockLocalAuthPlatform;
    late MockSecureStorageService mockSecureStorageService;
    late MockDashboardData mockDashboardData;

    // Mock TransactionSummary
    final mockSummary = TransactionSummary(
      totalIncome: 0.0,
      totalExpenses: 0.0,
      netBalance: 0.0,
      transactionCount: 0,
    );

                setUp(() {
                  mockLocalAuthPlatform = MockLocalAuthPlatform();
                  LocalAuthPlatform.instance = mockLocalAuthPlatform;
                  when(() => mockLocalAuthPlatform.isDeviceSupported()).thenAnswer((_) async => false);
          
                  mockSecureStorageService = MockSecureStorageService();
                  when(() => mockSecureStorageService.readSecureData(any())).thenAnswer((_) async => null); // Default: no biometric key
          
                  mockDashboardData = MockDashboardData();
                  when(() => mockDashboardData.summary).thenReturn(mockSummary);
                  when(() => mockDashboardData.spendingByCategory).thenReturn([]);
                  when(() => mockDashboardData.recentTransactions).thenReturn([]);
                });    testWidgets('LedgerZeroApp builds without crashing', (WidgetTester tester) async {
      // Build our app and trigger a frame.
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            secureStorageServiceProvider.overrideWith((ref) => mockSecureStorageService),
            dashboardDataProvider.overrideWith((ref) {
              when(() => mockDashboardData.spendingTrend).thenReturn([]);
              when(() => mockDashboardData.topPayees).thenReturn([]);
              return Future.value(mockDashboardData);
            }),
          ],
          child: const LedgerZeroApp(),
        ),
      );
      await tester.pump(const Duration(seconds: 2)); // Wait for auth/animations without getting stuck

      // Verify that the app title is present.
      expect(find.text('Ledger Zero'), findsOneWidget);
    });
  });
}