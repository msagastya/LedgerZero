import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:ledger_zero/services/contact_service.dart';

import 'package:ledger_zero/providers.dart'; 
import 'package:ledger_zero/utils/app_exceptions.dart'; 
import 'package:ledger_zero/utils/constants.dart'; 
import 'package:ledger_zero/services/reminder_service.dart'; 
import 'package:ledger_zero/services/google_drive_service.dart'; 
import 'package:ledger_zero/services/local_backup_service.dart'; 



import 'package:csv/csv.dart';
import 'package:share_plus/share_plus.dart';
import 'package:path_provider/path_provider.dart';

class SettingsPage extends ConsumerStatefulWidget {
  const SettingsPage({super.key});

  @override
  ConsumerState<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends ConsumerState<SettingsPage> {
  final BiometricService _biometricService = BiometricService();
  final ContactService _contactService = ContactService();
  final ReminderService _reminderService = ReminderService();
  final GoogleDriveService _googleDriveService = GoogleDriveService();
  final LocalBackupService _localBackupService = LocalBackupService();

  bool _isBiometricsAvailable = false;
  bool _isBiometricAuthEnabled = false;
  bool _isSmsReadingEnabled = false;

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    try {
      _isBiometricsAvailable = await _biometricService.canCheckBiometrics();
    } on BiometricException catch (e) {
      _isBiometricsAvailable = false;
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Biometric availability check failed: ${e.message}')),
      );
    }
    final secureStorage = ref.read(secureStorageServiceProvider);
    _isBiometricAuthEnabled = (await secureStorage.readSecureData(AppConstants.biometricAuthEnabledKey)) == 'true';
    
    _isSmsReadingEnabled = (await secureStorage.readSecureData(AppConstants.smsReadingEnabledKey)) == 'true';
    
    setState(() {});
  }

  Future<void> _toggleBiometricAuth(bool value) async {
    final secureStorage = ref.read(secureStorageServiceProvider);

    if (value) {
      try {
        bool authenticated = await _biometricService.authenticate();
        if (authenticated) {
          setState(() => _isBiometricAuthEnabled = true);
          await secureStorage.writeSecureData(AppConstants.biometricAuthEnabledKey, 'true');
          if (!mounted) return;
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Biometric authentication enabled.')),
          );
        } else {
          if (!mounted) return;
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Biometric authentication cancelled.')),
          );
        }
      } on BiometricException catch (e) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to enable biometric authentication: ${e.message}')),
        );
        setState(() => _isBiometricAuthEnabled = false);
      }
    } else {
      setState(() => _isBiometricAuthEnabled = false);
      await secureStorage.writeSecureData(AppConstants.biometricAuthEnabledKey, 'false');
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Biometric authentication disabled.')),
      );
    }
  }

  Future<void> _showContactsDialog() async {
    if (await _contactService.requestContactPermission()) {
      final contacts = await _contactService.getContacts();
      if (!mounted) return;
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Your Contacts'),
          content: SizedBox(
            width: double.maxFinite,
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: contacts.length,
              itemBuilder: (context, index) {
                final contact = contacts[index];
                return ListTile(
                  title: Text(contact.displayName),
                  subtitle: Text(contact.phones.isNotEmpty ? contact.phones.first.number : 'No phone'),
                );
              },
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                if (!mounted) return;
                Navigator.of(context).pop();
              },
              child: const Text('Close'),
            ),
          ],
        ),
      );
    } else {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Contact permission denied.')),
      );
    }
  }

  Future<void> _toggleSmsReading(bool value) async {
    final secureStorage = ref.read(secureStorageServiceProvider);
    final smsService = ref.read(smsServiceProvider);

    setState(() => _isSmsReadingEnabled = value);
    await secureStorage.writeSecureData(AppConstants.smsReadingEnabledKey, value.toString());

    if (value) {
      final granted = await smsService.requestPermission();
      if (!granted) {
        setState(() => _isSmsReadingEnabled = false);
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('SMS Permission Denied')),
        );
      } else {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('SMS Reading Enabled. Manage your banks below.')),
        );
      }
    }
  }

  Future<void> _exportToCsv() async {
    final repo = ref.read(transactionRepositoryProvider);
    final transactions = await repo.getAllTransactionsForExport();

    List<List<dynamic>> rows = [];
    rows.add(["Date", "Type", "Category", "Amount", "Account", "Description", "Payee", "Payment Mode"]);

    for (var t in transactions) {
      rows.add([
        t.transaction.timestamp.toIso8601String(),
        t.transaction.type,
        t.category?.name ?? 'Uncategorized',
        t.transaction.amount,
        t.account?.name ?? 'Unknown',
        t.party?.name ?? '',
        t.paymentApp?.name ?? 'Cash/Other',
      ]);
    }

    String csv = const ListToCsvConverter().convert(rows);
    final dir = await getApplicationDocumentsDirectory();
    final file = File("${dir.path}/ledger_zero_export.csv");
    await file.writeAsString(csv);

    if (!mounted) return;
    
    // Use share_plus
    // ignore: deprecated_member_use, deprecated_member_use_from_same_package
    final result = await Share.shareXFiles([XFile(file.path)], text: 'Ledger Zero Transactions Export');
    
    if (result.status == ShareResultStatus.success) {
      if (mounted) {
       ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Export shared successfully')));
      }
    }
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
      child: Text(
        title,
        style: TextStyle(
          color: Theme.of(context).primaryColor,
          fontWeight: FontWeight.bold,
          fontSize: 14,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(8.0),
        children: [
          _buildSectionHeader(context, 'Security & Permissions'),
          Card(
            child: Column(
              children: [
                if (_isBiometricsAvailable)
                  SwitchListTile(
                    title: const Text('Enable Biometric Authentication'),
                    subtitle: const Text('Use fingerprint/face ID to unlock the app.'),
                    value: _isBiometricAuthEnabled,
                    onChanged: _toggleBiometricAuth,
                  )
                else
                  ListTile(
                    title: const Text('Biometric Authentication'),
                    subtitle: Text(
                      _isBiometricsAvailable
                          ? 'No biometrics available on this device.'
                          : 'Biometrics unavailable or not set up.',
                    ),
                  ),
                const Divider(height: 1),
                ListTile(
                  title: const Text('View Contacts (for testing)'),
                  subtitle: const Text('Request permission and display your contacts.'),
                  onTap: _showContactsDialog,
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 16),
          _buildSectionHeader(context, 'SMS Integration'),
          Card(
            child: Column(
              children: [
                SwitchListTile(
                  title: const Text('Auto-read Bank SMS'),
                  subtitle: const Text('Automatically detect transactions from bank messages.'),
                  value: _isSmsReadingEnabled,
                  onChanged: _toggleSmsReading,
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),
          _buildSectionHeader(context, 'Data Management'),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.file_download),
                  title: const Text('Export Transactions to CSV'),
                  subtitle: const Text('Share your data as a spreadsheet.'),
                  onTap: _exportToCsv,
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.save),
                  title: const Text('Local Backup'),
                  subtitle: const Text('Save database to a local file.'),
                  onTap: () async {
                    try {
                      await _localBackupService.backupDatabase();
                      if (mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Backup started...')),
                        );
                      }
                    } catch (e) {
                      if (mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Backup failed: $e')),
                        );
                      }
                    }
                  },
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.restore),
                  title: const Text('Local Restore'),
                  subtitle: const Text('Restore database from a local file.'),
                  onTap: () async {
                    try {
                      await _localBackupService.restoreDatabase();
                      if (mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Restore completed. Please restart the app.')),
                        );
                      }
                    } catch (e) {
                      if (mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Restore failed: $e')),
                        );
                      }
                    }
                  },
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.cloud_upload),
                  title: const Text('Backup to Google Drive'),
                  subtitle: const Text('Save your database to Google Drive.'),
                  onTap: () async {
                    await _googleDriveService.signInAndBackup();
                    if (mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Backup process initiated (Check logs for status)')),
                      );
                    }
                  },
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.cloud_download),
                  title: const Text('Restore from Google Drive'),
                  subtitle: const Text('Restore your database from Google Drive.'),
                  onTap: () async {
                    await _googleDriveService.signInAndRestore();
                    if (mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                         const SnackBar(content: Text('Restore process initiated (Check logs for status)')),
                      );
                    }
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _buildSectionHeader(context, 'Feature Testing'),
          Card(
            child: Column(
              children: [
                const Padding(
                  padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
                  child: Text('Reminder Actions', style: TextStyle(fontWeight: FontWeight.bold)),
                ),
                ListTile(
                  leading: const Icon(Icons.email),
                  title: const Text('Send Test Email'),
                  onTap: () => _reminderService.sendEmailReminder(
                    recipientEmail: 'test@example.com',
                    subject: 'Test Email Reminder',
                    body: 'This is a test email reminder from Ledger Zero.',
                  ),
                ),
                ListTile(
                  leading: const Icon(Icons.message),
                  title: const Text('Send Test WhatsApp'),
                  onTap: () => _reminderService.sendWhatsAppReminder(
                    phoneNumber: '+1234567890', 
                    message: 'This is a test WhatsApp reminder from Ledger Zero.',
                  ),
                ),
                ListTile(
                  leading: const Icon(Icons.sms),
                  title: const Text('Send Test SMS'),
                  onTap: () => _reminderService.sendSmsReminder(
                    phoneNumber: '+1234567890', 
                    message: 'This is a test SMS reminder from Ledger Zero.',
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
