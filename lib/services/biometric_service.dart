import 'package:local_auth/local_auth.dart';
import 'package:flutter/services.dart';
import 'package:ledger_zero/utils/app_exceptions.dart';

class BiometricService {
  final LocalAuthentication auth = LocalAuthentication();

  Future<bool> canCheckBiometrics() async {
    try {
      // Use isDeviceSupported for newer versions
      return await auth.isDeviceSupported();
    } on PlatformException catch (e) {
      throw BiometricException('Failed to check biometrics: ${e.message}');
    }
  }

  Future<List<BiometricType>> getAvailableBiometrics() async {
    try {
      return await auth.getAvailableBiometrics();
    } on PlatformException catch (e) {
      throw BiometricException('Failed to get available biometrics: ${e.message}');
    }
  }

  Future<bool> authenticate() async {
    try {
      // Use simplified call first to ensure compatibility
      return await auth.authenticate(
        localizedReason: 'Please authenticate to access sensitive data',
      );
    } on PlatformException catch (_) {
      // ... handling ...
      return false;
    } catch (_) {
      return false;
    }
  }
}