import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

class AppDetectionService {
  static const MethodChannel _channel = MethodChannel('com.ledgerzero.ledger_zero/app_utils');

  Future<bool> isAppInstalled(String packageName) async {
    try {
      final bool? result = await _channel.invokeMethod('isAppInstalled', {'packageName': packageName});
      return result ?? false;
    } on PlatformException catch (e) {
      // Handle error, e.g., method not found on platform
      debugPrint("Failed to check app installation: '${e.message}'.");
      return false;
    }
  }
}
