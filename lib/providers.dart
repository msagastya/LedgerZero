import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart'; 
import 'package:ledger_zero/data/local_db.dart';
import 'package:ledger_zero/data/transaction_repository.dart';
import 'package:ledger_zero/services/contact_service.dart';
import 'package:ledger_zero/services/secure_storage_service.dart';
import 'package:ledger_zero/services/speech_to_text_service.dart'; 
import 'package:ledger_zero/services/local_backup_service.dart'; 
import 'package:ledger_zero/services/sms_service.dart'; 

import 'package:ledger_zero/services/notification_service.dart'; 
import 'package:ledger_zero/services/app_detection_service.dart'; // Import AppDetectionService
import 'package:ledger_zero/services/biometric_service.dart'; // Import BiometricService

export 'package:ledger_zero/providers/currency_provider.dart'; 
export 'package:ledger_zero/services/tts_service.dart'; 
export 'package:ledger_zero/services/biometric_service.dart'; 
export 'package:ledger_zero/services/sms_service.dart'; 
export 'package:ledger_zero/services/notification_service.dart'; 
export 'package:ledger_zero/services/app_detection_service.dart'; // Export AppDetectionService

// Provider for the AppDatabase (singleton)
final databaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(() => db.close());
  return db;
});

// Provider for SecureStorageService
final secureStorageServiceProvider = Provider<SecureStorageService>((ref) => SecureStorageService());

// Provider for LocalBackupService
final localBackupServiceProvider = Provider<LocalBackupService>((ref) => LocalBackupService());

// Provider for SmsService
final smsServiceProvider = Provider<SmsService>((ref) => SmsService());

// Provider for NotificationService
final notificationServiceProvider = Provider<NotificationService>((ref) => NotificationService());

// Provider for AppDetectionService
final appDetectionServiceProvider = Provider<AppDetectionService>((ref) => AppDetectionService());

// Provider for BiometricService
final biometricServiceProvider = Provider<BiometricService>((ref) => BiometricService());

// NotifierProvider for SpeechToTextService
final speechToTextServiceProvider = NotifierProvider<SpeechToTextService, SpeechToTextServiceState>(
  () => SpeechToTextService(),
);

// Provider for the TransactionRepository
final transactionRepositoryProvider = Provider<TransactionRepository>((ref) {
  final db = ref.read(databaseProvider);
  return TransactionRepository(db, ref);
});

// Stream provider for categories
final categoriesStreamProvider = StreamProvider<List<Category>>((ref) {
  final db = ref.watch(databaseProvider);
  return db.select(db.categories).watch();
});

// Stream provider for accounts
final accountsStreamProvider = StreamProvider<List<Account>>((ref) {
  final db = ref.watch(databaseProvider);
  return db.select(db.accounts).watch();
});

// Stream provider for investments
final investmentsStreamProvider = StreamProvider<List<Investment>>((ref) {
  final db = ref.watch(databaseProvider);
  return db.select(db.investments).watch();
});

// Stream provider for liabilities
final liabilitiesStreamProvider = StreamProvider<List<Liability>>((ref) {
  final db = ref.watch(databaseProvider);
  return db.select(db.liabilities).watch();
});

// Stream provider for payment apps
final paymentAppsStreamProvider = StreamProvider<List<PaymentApp>>((ref) {
  final db = ref.watch(databaseProvider);
  return db.select(db.paymentApps).watch();
});

// Provider for ContactService
final contactServiceProvider = Provider<ContactService>((ref) => ContactService());

// State providers for filters
final selectedCategoryIdProvider = StateProvider<String?>((ref) => null);
final selectedAccountIdProvider = StateProvider<String?>((ref) => null);
final selectedPaymentAppIdProvider = StateProvider<String?>((ref) => null);
final selectedMonthProvider = StateProvider<DateTime?>((ref) => null);

// State provider for filters
final transactionFilterProvider = StateProvider<TransactionFilter>((ref) => TransactionFilter());

// Stream provider for all transactions with details
final allTransactionsProvider = StreamProvider<List<TransactionWithDetails>>((ref) {
  final repository = ref.watch(transactionRepositoryProvider);
  final filter = ref.watch(transactionFilterProvider);

  return repository.watchAllTransactionsWithDetails(filter);
});