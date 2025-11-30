import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ledger_zero/ui/biometric_lock.dart';
import 'package:ledger_zero/ui/dashboard.dart';
import 'package:ledger_zero/ui/floating_mic_widget.dart';
import 'package:ledger_zero/ui/theme.dart';
import 'package:ledger_zero/providers.dart'; 

import 'package:ledger_zero/utils/app_exceptions.dart'; 
import 'package:ledger_zero/utils/constants.dart'; 

// ignore: unnecessary_import
import 'package:ledger_zero/services/notification_service.dart'; 

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await NotificationService().init(); 
  runApp(const ProviderScope(child: LedgerZeroApp()));
}

@pragma("vm:entry-point")
void overlayMain() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: FloatingMicWidget(),
    ),
  );
}

class LedgerZeroApp extends StatelessWidget {
  const LedgerZeroApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ledger Zero',
      theme: AppTheme.lightTheme,
      home: const AuthGate(),
    );
  }
}

class AuthGate extends ConsumerStatefulWidget {
  const AuthGate({super.key});

  @override
  ConsumerState<AuthGate> createState() => _AuthGateState();
}

class _AuthGateState extends ConsumerState<AuthGate> {
  bool _authenticated = false;
  bool _biometricAuthRequired = false; 
  bool _authAttempted = false; 
  String _statusMessage = 'Please authenticate to continue.'; 
  late final BiometricService _biometricService;

  @override
  void initState() {
    super.initState();
    _biometricService = ref.read(biometricServiceProvider);
    _loadBiometricStatus();
  }

  Future<void> _loadBiometricStatus() async {
    final secureStorage = ref.read(secureStorageServiceProvider);
    final bool biometricEnabledInSettings = (await secureStorage.readSecureData(AppConstants.biometricAuthEnabledKey)) == 'true';
    bool biometricsAvailableOnDevice = false;

    try {
      biometricsAvailableOnDevice = await _biometricService.canCheckBiometrics();
    } on BiometricException catch (e) {
      debugPrint('Biometric availability check failed: ${e.message}');
      _statusMessage = 'Biometrics not available: ${e.message}';
    }

    if (biometricEnabledInSettings && biometricsAvailableOnDevice) {
      setState(() {
        _biometricAuthRequired = true;
        _authAttempted = false; 
      });
      _authenticateNow(); 
    } else {
      if (mounted) {
        setState(() {
          _authenticated = true;
        });
      }
    }
  }

  Future<void> _authenticateNow() async {
    if (mounted) {
      setState(() {
        _authAttempted = true; 
        _statusMessage = 'Authenticating...';
      });
    }

    bool result = false;
    try {
      result = await _biometricService.authenticate(); 
    } on BiometricException catch (e) {
      debugPrint('Biometric authentication failed: ${e.message}');
      if (mounted) {
        setState(() {
          _statusMessage = 'Authentication error: ${e.message}. Please try again.';
        });
      }
      result = false;
    }

    if (mounted) {
      setState(() {
        _authenticated = result;
        if (!result) {
          _statusMessage = 'Authentication failed or cancelled. Try again.';
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_authenticated) {
      return const DashboardScreen();
    } else if (_biometricAuthRequired && _authAttempted) {
      return BiometricLockScreen(
        onAuthenticated: _authenticateNow,
        message: _statusMessage, 
      );
    } else if (_biometricAuthRequired && !_authAttempted) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    } else {
      return const DashboardScreen();
    }
  }
}
