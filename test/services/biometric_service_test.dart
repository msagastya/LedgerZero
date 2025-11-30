import 'package:flutter_test/flutter_test.dart';

import 'package:local_auth_platform_interface/local_auth_platform_interface.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart'; // Added import
import 'package:flutter/services.dart';
import 'package:mocktail/mocktail.dart';
import 'package:ledger_zero/services/biometric_service.dart';
import 'package:ledger_zero/utils/app_exceptions.dart';

// Mock LocalAuthPlatform
class MockLocalAuthPlatform extends Mock
    with MockPlatformInterfaceMixin
    implements LocalAuthPlatform {}

void main() {
  late BiometricService biometricService;
  late MockLocalAuthPlatform mockLocalAuthPlatform;

  setUpAll(() {
    // Register fallback values for any() calls for non-nullable types
    registerFallbackValue(const AuthenticationOptions());
    registerFallbackValue(const <AuthMessages>[]);
  });

  setUp(() {
    mockLocalAuthPlatform = MockLocalAuthPlatform();
    // Set the mock as the platform instance
    LocalAuthPlatform.instance = mockLocalAuthPlatform;
    // BiometricService initializes its own LocalAuthentication, which uses the mocked platform
    biometricService = BiometricService();

    TestWidgetsFlutterBinding.ensureInitialized();
  });

  group('BiometricService', () {
    test('canCheckBiometrics returns true on success', () async {
      when(() => mockLocalAuthPlatform.isDeviceSupported()).thenAnswer((_) async => true);
      final result = await biometricService.canCheckBiometrics();
      expect(result, true);
    });

    test('canCheckBiometrics throws BiometricException on PlatformException', () async {
      when(() => mockLocalAuthPlatform.isDeviceSupported()).thenThrow(
          PlatformException(code: 'NotAvailable', message: 'Biometrics not available'));

      expect(() => biometricService.canCheckBiometrics(), throwsA(isA<BiometricException>()));
    });

    test('getAvailableBiometrics returns list on success', () async {
      when(() => mockLocalAuthPlatform.getEnrolledBiometrics()).thenAnswer((_) async => [BiometricType.face, BiometricType.fingerprint]);

      final result = await biometricService.getAvailableBiometrics();
      expect(result, [BiometricType.face, BiometricType.fingerprint]);
    });

    test('getAvailableBiometrics throws BiometricException on PlatformException', () async {
      when(() => mockLocalAuthPlatform.getEnrolledBiometrics()).thenThrow(
          PlatformException(code: 'NotEnrolled', message: 'No biometrics enrolled'));

      expect(() => biometricService.getAvailableBiometrics(), throwsA(isA<BiometricException>()));
    });

    test('authenticate returns true on successful authentication', () async {
      when(() => mockLocalAuthPlatform.authenticate(
        localizedReason: any(named: 'localizedReason'),
        options: any(named: 'options'),
        authMessages: any(named: 'authMessages'),
      )).thenAnswer((_) async => true);

      final result = await biometricService.authenticate();
      expect(result, true);
    });

    test('authenticate returns false when user cancels', () async {
      when(() => mockLocalAuthPlatform.authenticate(
        localizedReason: any(named: 'localizedReason'),
        options: any(named: 'options'),
        authMessages: any(named: 'authMessages'),
      )).thenThrow(PlatformException(code: 'Canceled', message: 'User cancelled'));

      final result = await biometricService.authenticate();
      expect(result, false);
    });

    test('authenticate returns false on other PlatformException codes', () async {
      // Updated expectation: The service catches generic exceptions and returns false
      when(() => mockLocalAuthPlatform.authenticate(
        localizedReason: any(named: 'localizedReason'),
        options: any(named: 'options'),
        authMessages: any(named: 'authMessages'),
      )).thenThrow(PlatformException(code: 'LockedOut', message: 'Too many attempts'));

      final result = await biometricService.authenticate();
      expect(result, false);
    });
  });
}
