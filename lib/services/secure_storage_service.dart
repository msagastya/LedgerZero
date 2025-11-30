import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// A service for securely storing and retrieving sensitive data using `flutter_secure_storage`.
///
/// This service provides a wrapper around `FlutterSecureStorage` to
/// perform read, write, and delete operations for sensitive key-value pairs.
class SecureStorageService {
  final _storage = const FlutterSecureStorage();

  /// Writes a key-value pair securely to the device storage.
  ///
  /// The [key] is the identifier for the data.
  /// The [value] is the data to be stored securely.
  Future<void> writeSecureData(String key, String value) async {
    await _storage.write(key: key, value: value);
  }

  /// Reads a securely stored value associated with the given [key].
  ///
  /// Returns the stored [String] value, or `null` if the key is not found.
  Future<String?> readSecureData(String key) async {
    return await _storage.read(key: key);
  }

  /// Deletes the securely stored value associated with the given [key].
  Future<void> deleteSecureData(String key) async {
    await _storage.delete(key: key);
  }

  /// Deletes all securely stored key-value pairs by this service.
  Future<void> deleteAllSecureData() async {
    await _storage.deleteAll();
  }
}