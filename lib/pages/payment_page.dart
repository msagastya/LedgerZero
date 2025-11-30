import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ledger_zero/providers.dart';
import 'package:ledger_zero/data/local_db.dart' as db;
import 'package:android_intent_plus/android_intent.dart';
import 'package:uuid/uuid.dart';
import 'package:drift/drift.dart' as d;


import 'package:flutter_contacts/flutter_contacts.dart';
import 'package:ledger_zero/shared/widgets/contact_picker_screen.dart';

class PaymentPage extends ConsumerStatefulWidget {
  const PaymentPage({super.key});

  @override
  ConsumerState<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends ConsumerState<PaymentPage> {
  final _amountController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _payeeController = TextEditingController();
  
  String? _selectedAccountId;
  String? _selectedCategoryId = 'cat_shopping'; 
  
  // App Selection State
  String? _selectedAppPackage;
  String? _selectedAppName;
  
  bool _isForOther = false;
  Contact? _selectedBeneficiaryContact;
  String? _manualBeneficiaryName;

  List<Map<String, String>> _availableApps = [];
  bool _isLoadingApps = true;

  final List<Map<String, String>> _supportedApps = [
    {'name': 'Google Pay', 'package': 'com.google.android.apps.nbu.paisa.user', 'icon': '58423'}, 
    {'name': 'PhonePe', 'package': 'com.phonepe.app', 'icon': '58423'},
    {'name': 'Paytm', 'package': 'net.one97.paytm', 'icon': '58423'},
    {'name': 'BHIM', 'package': 'in.org.npci.upiapp', 'icon': '58423'},
    {'name': 'CRED', 'package': 'com.dreamplug.androidapp', 'icon': '58423'},
    {'name': 'Amazon Pay', 'package': 'in.amazon.mShop.android.shopping', 'icon': '58423'},
  ];

  @override
  void initState() {
    super.initState();
    _detectInstalledApps();
  }

  Future<void> _detectInstalledApps() async {
    final detectionService = ref.read(appDetectionServiceProvider);
    List<Map<String, String>> available = [];

    for (var app in _supportedApps) {
      bool installed = await detectionService.isAppInstalled(app['package']!);
      if (installed) {
        available.add(app);
      }
    }

    // Fallback: If detection fails, show all
    if (available.isEmpty) {
       available = _supportedApps; 
    }

    if (mounted) {
      setState(() {
        _availableApps = available;
        _isLoadingApps = false;
      });
    }
  }

  Future<void> _pickPayeeContact() async {
    final selected = await Navigator.push<Contact>(
      context,
      MaterialPageRoute(builder: (context) => const ContactPickerScreen()),
    );
    if (selected != null && mounted) {
      setState(() {
        _payeeController.text = selected.displayName;
      });
    }
  }

  Future<void> _pickBeneficiaryContact() async {
    final selected = await Navigator.push<Contact>(
      context,
      MaterialPageRoute(builder: (context) => const ContactPickerScreen()),
    );
    if (selected != null && mounted) {
      setState(() {
        _selectedBeneficiaryContact = selected;
      });
    }
  }

  Future<void> _processPayment() async {
    if (_selectedAccountId == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please select a Bank Account.')));
      return;
    }
    if (_selectedAppPackage == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please select a Payment App.')));
      return;
    }
    if (_amountController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please enter an Amount.')));
      return;
    }

    final amount = double.tryParse(_amountController.text) ?? 0.0;
    if (amount <= 0) return;

    // 1. Auto-Register Payment App in DB if missing
    final dbProvider = ref.read(databaseProvider);
    final existingApp = await (dbProvider.select(dbProvider.paymentApps)
          ..where((tbl) => tbl.name.equals(_selectedAppName!)))
        .getSingleOrNull();
    
    String paymentAppId;
    if (existingApp != null) {
      paymentAppId = existingApp.uuid;
    } else {
      paymentAppId = const Uuid().v4();
      await dbProvider.into(dbProvider.paymentApps).insert(
        db.PaymentAppsCompanion.insert(
          uuid: paymentAppId, 
          name: _selectedAppName!,
          icon: const d.Value('58423'),
        )
      );
    }

    // 2. Create Draft Transaction (Pending)
    final transactionUuid = const Uuid().v4();
    final repo = ref.read(transactionRepositoryProvider);
    
    Map<String, dynamic> beneficiaryDetails = _isForOther
        ? {
            'type': 'other',
            'contact': _selectedBeneficiaryContact != null
                ? {
                    'name': _selectedBeneficiaryContact!.displayName,
                    'phone': _selectedBeneficiaryContact!.phones.isNotEmpty ? _selectedBeneficiaryContact!.phones.first.number : '',
                  }
                : {'name': _manualBeneficiaryName ?? ''},
          }
        : {'type': 'self'};

    await repo.addTransaction(
      uuid: transactionUuid,
      amount: amount,
      type: 'expense',
      description: _descriptionController.text.isNotEmpty ? _descriptionController.text : 'Payment to ${_payeeController.text.isNotEmpty ? _payeeController.text : _selectedAppName}',
      categoryId: _selectedCategoryId!,
      accountId: _selectedAccountId!,
      paymentAppId: paymentAppId,
      status: 'pending', // DRAFT
      timestamp: DateTime.now(),
      beneficiaryDetails: beneficiaryDetails,
      partyId: null,
      paymentDetails: {
        'mode': _selectedAccountId,
        'app': paymentAppId,
        'payee': _payeeController.text,
      }
    );

    // 3. Schedule Reminder (5 mins)
    final notificationService = ref.read(notificationServiceProvider);
    await notificationService.scheduleDailyNotification(
      id: transactionUuid.hashCode, 
      title: 'Confirm Payment',
      body: 'Did your payment of $amount via $_selectedAppName go through?',
      hour: DateTime.now().add(const Duration(minutes: 5)).hour,
      minute: DateTime.now().add(const Duration(minutes: 5)).minute,
    );

    // 4. Launch App
    try {
      final String amountStr = amount.toStringAsFixed(2);
      final String currencyCode = 'INR'; // Hardcoded as per user's preference (INR) and UPI standard
      
      String upiUri = 'upi://pay?am=$amountStr&cu=$currencyCode';

      // Add transaction note (description)
      final String transactionNote = _descriptionController.text.isNotEmpty ? Uri.encodeComponent(_descriptionController.text) : Uri.encodeComponent('Ledger Zero Payment');
      upiUri += '&tn=$transactionNote';

      // Add payee VPA if available and looks like a VPA
      final String payeeText = _payeeController.text;
      if (RegExp(r'^[a-zA-Z0-9.\-_]{2,256}@[a-zA-Z]{2,64}$').hasMatch(payeeText)) { // Simple regex for VPA
        upiUri += '&pa=$payeeText';
      } else {
        // If not a VPA, set pn (Payee Name)
        upiUri += '&pn=${Uri.encodeComponent(payeeText.isNotEmpty ? payeeText : "Recipient")}';
      }

      final intent = AndroidIntent(
        action: 'android.intent.action.VIEW',
        data: upiUri,
        package: _selectedAppPackage, // Specify package to target selected app
      );

      await intent.launch();
    } catch (e) {
      if (!mounted) return;
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Error Launching UPI App'),
          content: Text('Could not launch UPI app: $e. Please ensure a UPI app is installed and configured.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('OK'),
            ),
          ],
        ),
      );
      return; // Stop further processing if app launch fails
    }

    if (!mounted) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      Navigator.pop(context);
    });
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Draft saved. Confirmation reminder set.')));
  }

  @override
  Widget build(BuildContext context) {
    final accountsAsync = ref.watch(accountsStreamProvider);
    final categoriesAsync = ref.watch(categoriesStreamProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Quick Pay')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Amount
            TextField(
              controller: _amountController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                labelText: 'Amount',
                border: const OutlineInputBorder(),
                prefixText: ref.watch(currencySymbolProvider),
              ),
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            // Category
            categoriesAsync.when(
              data: (cats) => DropdownButtonFormField<String>(
                initialValue: cats.any((c) => c.uuid == _selectedCategoryId) ? _selectedCategoryId : null,
                decoration: const InputDecoration(labelText: 'Category', border: OutlineInputBorder()),
                items: cats.map((c) => DropdownMenuItem(value: c.uuid, child: Text(c.name))).toList(),
                onChanged: (val) => setState(() => _selectedCategoryId = val),
              ),
              loading: () => const SizedBox(),
              error: (_,__) => const SizedBox(),
            ),
            const SizedBox(height: 16),

            // Description
            TextField(
              controller: _descriptionController,
              decoration: const InputDecoration(
                labelText: 'Description (Optional)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),

            // To Person (Payee)
            TextField(
              controller: _payeeController,
              decoration: InputDecoration(
                labelText: 'To Person / Payee',
                border: const OutlineInputBorder(),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.contacts),
                  onPressed: _pickPayeeContact,
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Bank
            accountsAsync.when(
              data: (accounts) {
                final validAccounts = accounts.where((a) => 
                  a.accountType == db.AccountType.bank || 
                  a.accountType == db.AccountType.card || 
                  a.accountType == db.AccountType.wallet
                ).toList();

                return DropdownButtonFormField<String>(
                  initialValue: validAccounts.any((a) => a.uuid == _selectedAccountId) ? _selectedAccountId : null,
                  decoration: const InputDecoration(labelText: 'Pay From (Bank)', border: OutlineInputBorder()),
                  items: validAccounts.map((acc) => DropdownMenuItem(
                    value: acc.uuid,
                    child: Text(acc.name),
                  )).toList(),
                  onChanged: (val) => setState(() => _selectedAccountId = val),
                );
              },
              loading: () => const LinearProgressIndicator(),
              error: (_,__) => const SizedBox(),
            ),
            const SizedBox(height: 24),

            // Payment App Dropdown
            const Text('Pay With:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 10),
            if (_isLoadingApps)
              const LinearProgressIndicator()
            else
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(
                  labelText: 'Select Payment App',
                  border: OutlineInputBorder(),
                ),
                initialValue: _selectedAppPackage,
                items: _availableApps.map((app) {
                  return DropdownMenuItem<String>(
                    value: app['package'],
                    child: Row(
                      children: [
                        const Icon(Icons.payment, size: 20),
                        const SizedBox(width: 10),
                        Text(app['name']!),
                      ],
                    ),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value != null) {
                    final selectedApp = _availableApps.firstWhere((a) => a['package'] == value);
                    setState(() {
                      _selectedAppPackage = value;
                      _selectedAppName = selectedApp['name'];
                    });
                  }
                },
                hint: const Text('Choose App'),
              ),
            
            const SizedBox(height: 24),

            // For Me / For Others
            SwitchListTile(
              title: const Text('For Someone Else?'),
              value: _isForOther,
              onChanged: (v) => setState(() => _isForOther = v),
            ),
            if (_isForOther) ...[
              Padding(
                padding: const EdgeInsets.only(left: 16.0),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(_selectedBeneficiaryContact?.displayName ?? _manualBeneficiaryName ?? 'Select Contact'),
                    ),
                    TextButton.icon(
                      icon: const Icon(Icons.contacts),
                      label: const Text('Pick'),
                      onPressed: _pickBeneficiaryContact,
                    ),
                  ],
                ),
              ),
              if (_selectedBeneficiaryContact == null)
                Padding(
                  padding: const EdgeInsets.only(left: 16.0),
                  child: TextField(
                    decoration: const InputDecoration(labelText: 'Or enter name'),
                    onChanged: (v) => _manualBeneficiaryName = v,
                  ),
                ),
            ],

            const SizedBox(height: 32),

            // Pay Button
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: _processPayment,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green[700],
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text('Pay & Save Draft', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}