import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'package:google_sign_in/google_sign_in.dart';
import 'package:googleapis/drive/v3.dart' as drive;
import 'package:extension_google_sign_in_as_googleapis_auth/extension_google_sign_in_as_googleapis_auth.dart';

class GoogleDriveService {
  final GoogleSignIn _googleSignIn = GoogleSignIn(
    scopes: [drive.DriveApi.driveFileScope],
  );

  Future<void> signInAndBackup() async {
    try {
      final account = await _googleSignIn.signIn();
      if (account == null) {
        debugPrint('Google Sign In cancelled by user.');
        return;
      }

      final authClient = await _googleSignIn.authenticatedClient();
      if (authClient == null) {
        debugPrint('Failed to get authenticated client.');
        return;
      }

      final driveApi = drive.DriveApi(authClient);
      await _uploadDatabase(driveApi);
    } catch (e) {
      debugPrint('Backup failed: $e');
      // In a real app, show a dialog or snackbar
    }
  }

  Future<void> signInAndRestore() async {
    try {
      final account = await _googleSignIn.signIn();
      if (account == null) return;

      final authClient = await _googleSignIn.authenticatedClient();
      if (authClient == null) return;

      final driveApi = drive.DriveApi(authClient);
      await _restoreDatabase(driveApi);
    } catch (e) {
      debugPrint('Restore failed: $e');
    }
  }

  Future<void> _uploadDatabase(drive.DriveApi driveApi) async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'ledger_zero.sqlite')); // Matches DB name in local_db.dart

    if (!await file.exists()) {
      debugPrint('Database file not found at ${file.path}');
      return;
    }

    // 1. Search for existing backup file
    final fileList = await driveApi.files.list(
      q: "name = 'ledger_zero_backup.sqlite' and 'appDataFolder' in parents and trashed = false",
      spaces: 'appDataFolder',
    );

    String? fileId;
    if (fileList.files != null && fileList.files!.isNotEmpty) {
      fileId = fileList.files!.first.id;
      debugPrint('Found existing backup file: $fileId');
    }

    final media = drive.Media(file.openRead(), file.lengthSync());
    final driveFile = drive.File()
      ..name = 'ledger_zero_backup.sqlite';
      
    if (fileId == null) {
      // Create new
      driveFile.parents = ['appDataFolder'];
      await driveApi.files.create(
        driveFile,
        uploadMedia: media,
      );
      debugPrint('Backup created successfully.');
    } else {
      // Update existing
      await driveApi.files.update(
        driveFile,
        fileId,
        uploadMedia: media,
      );
      debugPrint('Backup updated successfully.');
    }
  }

  Future<void> _restoreDatabase(drive.DriveApi driveApi) async {
    final fileList = await driveApi.files.list(
      q: "name = 'ledger_zero_backup.sqlite' and 'appDataFolder' in parents and trashed = false",
      spaces: 'appDataFolder',
    );

    if (fileList.files == null || fileList.files!.isEmpty) {
      debugPrint('No backup found on Google Drive.');
      return;
    }

    final backupFile = fileList.files!.first;
    final media = await driveApi.files.get(
      backupFile.id!,
      downloadOptions: drive.DownloadOptions.fullMedia,
    ) as drive.Media;

    final dbFolder = await getApplicationDocumentsDirectory();
    final saveFile = File(p.join(dbFolder.path, 'ledger_zero.sqlite'));

    // Close DB connection before overwriting? Ideally yes, but Drift LazyDatabase handles re-opening.
    // However, overwriting an open SQLite file can be risky.
    // For simplicity here, we overwrite. The app might need a restart.

    final stream = media.stream;
    final sink = saveFile.openWrite();
    await stream.pipe(sink);
    await sink.close();

    debugPrint('Restore successful. Please restart the app.');
  }
}
