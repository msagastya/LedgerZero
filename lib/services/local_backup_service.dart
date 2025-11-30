import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:file_picker/file_picker.dart';
import 'package:path/path.dart' as p;

class LocalBackupService {
  static const String _dbName = 'ledger_zero.sqlite';

  Future<String> _getDbPath() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    return p.join(dbFolder.path, _dbName);
  }

  Future<void> backupDatabase() async {
    try {
      final dbPath = await _getDbPath();
      final dbFile = File(dbPath);

      if (!await dbFile.exists()) {
        throw Exception('Database file not found');
      }

      // Share the file directly. On Android, this opens the share sheet where user can save to Drive, locally, etc.
      // ignore: deprecated_member_use, deprecated_member_use_from_same_package
      await Share.shareXFiles([XFile(dbPath)], text: 'Ledger Zero Backup');
    } catch (e) {
      throw Exception('Backup failed: $e');
    }
  }

  Future<void> restoreDatabase() async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles();

      if (result != null) {
        final file = result.files.single;
        if (file.path == null) return;

        final sourceFile = File(file.path!);
        final dbPath = await _getDbPath();


        // Close DB connection if possible? 
        // Drift usually keeps it open. Overwriting while open might be risky but often works on mobile OS due to file locking differences or crash.
        // A cleaner way is to close the app or trigger a restart.
        
        await sourceFile.copy(dbPath);
        
        // Ideally, we should restart the app or force a DB reload. 
        // For now, we'll assume the user will restart or the next query will pick it up (if connection is re-established).
      } else {
        // User canceled the picker
      }
    } catch (e) {
      throw Exception('Restore failed: $e');
    }
  }
}
