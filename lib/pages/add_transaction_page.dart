import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:drift/drift.dart' hide Column; 
import 'package:ledger_zero/data/local_db.dart' as db;
import 'package:ledger_zero/providers.dart';

import 'package:android_intent_plus/android_intent.dart'; 
import 'package:uuid/uuid.dart'; 

import 'package:flutter_contacts/flutter_contacts.dart';
import 'package:ledger_zero/shared/widgets/selection_modal.dart';
import 'package:ledger_zero/shared/widgets/contact_picker_screen.dart'; 


class AddTransactionPage extends ConsumerStatefulWidget {
  final Map<String, dynamic>? initialData; 

  const AddTransactionPage({super.key, this.initialData});

  @override
  ConsumerState<AddTransactionPage> createState() => _AddTransactionPageState();
}

class _AddTransactionPageState extends ConsumerState<AddTransactionPage> {
  // Basic fields
  final _amountController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _payeeController = TextEditingController();
  String _type = 'expense';
  String? _selectedCategoryId;
  String? _selectedCategoryName;
  String? _selectedAccountId;
  String? _selectedAccountName;
  String? _selectedToAccountId; 
  String? _selectedToAccountName; 
  String? _selectedPaymentAppId;
  String? _selectedPaymentAppName; // From PaymentPage

  String _selectedPaymentMode = 'cash';
  DateTime _selectedDate = DateTime.now();


  // Beneficiary
  bool _isForOther = false;
  Contact? _selectedContact;
  String? _manualBeneficiaryName;

  // EMI fields (optional)
  bool _hasEmi = false;
  final _principalController = TextEditingController();
  final _tenureController = TextEditingController();
  final _interestRateController = TextEditingController();
  final _processingFeeController = TextEditingController();
  final _gstOnInterestController = TextEditingController();
  final _gstOnFeeController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.initialData != null) {
      _populateInitialData();
    }
    
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (_selectedAccountId != null && _selectedAccountName == null) {
         final dbProvider = ref.read(databaseProvider);
         final account = await (dbProvider.select(dbProvider.accounts)..where((tbl) => tbl.uuid.equals(_selectedAccountId!))).getSingleOrNull();
         if (account != null) {
           setState(() {
             _selectedAccountName = account.name;
           });
         }
      }
    });
  }

  void _populateInitialData() {
    final data = widget.initialData!;
    if (data['amount'] != null) {
      _amountController.text = data['amount'].toString();
    }
    if (data['description'] != null) {
      _descriptionController.text = data['description'];
    }
    if (data['date'] != null) {
      _selectedDate = data['date'] is int 
          ? DateTime.fromMillisecondsSinceEpoch(data['date']) 
          : (data['date'] as DateTime);
    }
    if (data['type'] != null) {
      _type = data['type'];
    }
    if (data['paymentMode'] != null) {
      _selectedPaymentMode = data['paymentMode'];
    } else {
      _selectedPaymentMode = 'upi'; // Default for new Pay flow
    }
    if (data['linkedAccountId'] != null) {
      _selectedAccountId = data['linkedAccountId'];
    }

    // New for UPI flow from PaymentPage
    if (data['paymentAppId'] != null) {
      _selectedPaymentAppId = data['paymentAppId'];
    }
    if (data['paymentAppName'] != null) {
      _selectedPaymentAppName = data['paymentAppName'];
    }
  }

  @override
  void dispose() {
    _amountController.dispose();
    _descriptionController.dispose();
    _payeeController.dispose();
    _principalController.dispose();
    _tenureController.dispose();
    _interestRateController.dispose();
    _processingFeeController.dispose();
    _gstOnFeeController.dispose();
    super.dispose();
  }

  Future<void> _pickContact() async {
    final selected = await Navigator.push<Contact>(
      context,
      MaterialPageRoute(builder: (context) => const ContactPickerScreen()),
    );
    if (mounted) {
      if (selected != null) {
        setState(() => _selectedContact = selected);
      }
    }
  }

  Future<void> _pickPayeeContact() async {
    final selected = await Navigator.push<Contact>(
      context,
      MaterialPageRoute(builder: (context) => const ContactPickerScreen()),
    );
    if (mounted) {
      if (selected != null) {
        setState(() {
          _payeeController.text = selected.displayName;
        });
      }
    }
  }

  // Moved UPI app launch logic here
  Future<void> _launchUpiApp(String appName, String paymentAppId) async {
    final amount = double.tryParse(_amountController.text) ?? 0.0;
    if (amount <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Enter a valid amount')));
      return;
    }

    // Hardcoded mapping for popular apps (package names)
    final Map<String, String> appPackages = {
      'Google Pay': 'com.google.android.apps.nbu.paisa.user',
      'PhonePe': 'com.phonepe.app',
      'Paytm': 'net.one97.paytm',
      'BHIM': 'in.org.npci.upiapp',
      'CRED': 'com.dreamplug.androidapp',
    };
    final packageName = appPackages[appName] ?? '';

    if (packageName.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Could not find package for selected app.')));
      return;
    }

    // Launch App
    try {
      final intent = AndroidIntent(
        action: 'android.intent.action.VIEW',
        package: packageName,
        data: 'upi://pay', // Basic URI scheme to trigger UPI handling if supported by the specific package entry point
      );
      await intent.launch();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Could not launch $appName: $e')));
      }
    }
  }

  Future<void> _saveTransaction({bool launchUpi = false}) async {

    
    List<String> finalMissing = [];
    if (_amountController.text.isEmpty) finalMissing.add('Amount');
    
    if (_type == 'transfer') {
      if (_selectedAccountId == null) finalMissing.add('From Account');
      if (_selectedToAccountId == null) finalMissing.add('To Account');
    } else {
      if (_selectedCategoryId == null) finalMissing.add('Category');
      if (_selectedAccountId == null && _selectedPaymentMode != 'cash') finalMissing.add('Account');
      if (_selectedPaymentAppId == null && (_selectedPaymentMode == 'upi' || _selectedPaymentMode == 'card')) finalMissing.add('Payment App');
    }

    if (finalMissing.isNotEmpty) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Please fill: ${finalMissing.join(", ")}')),
        );
      }
      return;
    }

    final repo = ref.read(transactionRepositoryProvider);
    final amount = double.tryParse(_amountController.text) ?? 0.0;
    
    Map<String, dynamic> paymentDetails = {};
    Map<String, dynamic> beneficiaryDetails = {};

    if (_type == 'transfer') {
       final dbProvider = ref.read(databaseProvider);
       final transferCat = await (dbProvider.select(dbProvider.categories)..where((tbl) => tbl.uuid.equals('transfer_cat'))).getSingleOrNull();
       if (transferCat == null) {
         await dbProvider.into(dbProvider.categories).insert(
           db.CategoriesCompanion.insert(
             uuid: 'transfer_cat',
             name: 'Transfer',
             type: 'transfer', 
             displayOrder: const Value(100),
           )
         );
       }

       paymentDetails = {
         'mode': _selectedAccountId, 
         'toAccount': _selectedToAccountId, 
         'isTransfer': true,
       };
       beneficiaryDetails = {'type': 'self'}; 
    } else {
        paymentDetails = {
          'mode': _selectedAccountId,
          'app': _selectedPaymentAppId,
          'payee': _payeeController.text,
          if (_hasEmi)
            'emi': {
              'principal': double.tryParse(_principalController.text) ?? 0.0,
              'tenureMonths': int.tryParse(_tenureController.text) ?? 0,
              'interestRate': double.tryParse(_interestRateController.text) ?? 0.0,
              'processingFee': double.tryParse(_processingFeeController.text) ?? 0.0,
              'gstOnInterest': double.tryParse(_gstOnInterestController.text) ?? 0.0,
              'gstOnFee': double.tryParse(_gstOnFeeController.text) ?? 0.0,
            },
        };
        beneficiaryDetails = _isForOther
            ? {
                'type': 'other',
                'contact': _selectedContact != null
                    ? {
                        'name': _selectedContact!.displayName,
                        'phone': _selectedContact!.phones.isNotEmpty ? _selectedContact!.phones.first.number : '',
                      }
                    : {'name': _manualBeneficiaryName ?? ''},
              }
            : {'type': 'self'};
    }
    
    final status = launchUpi ? 'pending' : 'success';

    final transactionUuid = const Uuid().v4(); 

    await repo.addTransaction(
      amount: amount,
      type: _type,
      description: _descriptionController.text.isNotEmpty ? _descriptionController.text : null,
      categoryId: _type == 'transfer' ? 'transfer_cat' : (_selectedCategoryId ?? ''), 
      accountId: _selectedAccountId ?? '',
      paymentAppId: _type == 'transfer' ? null : ((_selectedPaymentMode == 'upi' || _selectedPaymentMode == 'card') ? _selectedPaymentAppId : null),
      partyId: null,
      paymentDetails: paymentDetails,
      beneficiaryDetails: beneficiaryDetails,
      timestamp: _selectedDate, 
      status: status, 
    );

    if (launchUpi) {
      final notificationService = ref.read(notificationServiceProvider);
      await notificationService.scheduleDailyNotification(
        id: transactionUuid.hashCode, 
        title: 'Confirm Payment',
        body: 'Did your payment of $amount via $_selectedPaymentAppName go through?',
        hour: DateTime.now().add(const Duration(minutes: 5)).hour,
        minute: DateTime.now().add(const Duration(minutes: 5)).minute,
      );
      await _launchUpiApp(_selectedPaymentAppName!, _selectedPaymentAppId!);
    }
    
    final ttsService = ref.read(ttsServiceProvider);
    await ttsService.speak("Transaction saved.");

    if (mounted) {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final dbProvider = ref.watch(databaseProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Add Transaction')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _amountController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                labelText: 'Amount',
                prefixText: ref.watch(currencySymbolProvider),
              ),
            ),
            const SizedBox(height: 20),
            TextField( 
              controller: _descriptionController,
              decoration: InputDecoration(
                labelText: 'Description',
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SegmentedButton<String>(
                  segments: const [
                    ButtonSegment(value: 'expense', label: Text('Expense')),
                    ButtonSegment(value: 'income', label: Text('Income')),
                    ButtonSegment(value: 'transfer', label: Text('Transfer')), 
                  ],
                  selected: {_type},
                  onSelectionChanged: (newSelection) {
                    setState(() {
                      _type = newSelection.first;
                    });
                  },
                ),
              ],
            ),
            const SizedBox(height: 20),
            
            if (_type == 'transfer') ...[
               ListTile(
                leading: const Icon(Icons.account_balance_wallet),
                title: const Text('From Account'),
                trailing: Text(_selectedAccountName ?? 'Select'),
                onTap: () async {
                   final accounts = await dbProvider.select(dbProvider.accounts).get();
                   if (!mounted) return;
                   showSelectionModal<db.Account>(
                    context: context,
                    title: 'Select From Account',
                    items: accounts,
                    displayItem: (acc) => acc.name,
                    onItemSelected: (db.Account selected) {
                      setState(() {
                        _selectedAccountId = selected.uuid;
                        _selectedAccountName = selected.name;
                      });
                    },
                  );
                },
              ),
              const SizedBox(height: 12),
              ListTile(
                leading: const Icon(Icons.login), 
                title: const Text('To Account'),
                trailing: Text(_selectedToAccountName ?? 'Select'),
                onTap: () async {
                   final accounts = await dbProvider.select(dbProvider.accounts).get();
                   if (!mounted) return;
                   showSelectionModal<db.Account>(
                    context: context,
                    title: 'Select To Account',
                    items: accounts,
                    displayItem: (acc) => acc.name,
                    onItemSelected: (db.Account selected) {
                      setState(() {
                        _selectedToAccountId = selected.uuid;
                        _selectedToAccountName = selected.name;
                      });
                    },
                  );
                },
              ),
            ] else ...[
                Center(
                  child: SegmentedButton<String>(
                    segments: const [
                      ButtonSegment(value: 'cash', label: Text('Cash')),
                      ButtonSegment(value: 'upi', label: Text('UPI')),
                      ButtonSegment(value: 'card', label: Text('Card')),
                      ButtonSegment(value: 'bank_transfer', label: Text('Bank Transfer')),
                    ],
                    selected: {_selectedPaymentMode},
                    onSelectionChanged: (newSelection) {
                      setState(() {
                        _selectedPaymentMode = newSelection.first;
                        _selectedAccountId = null;
                        _selectedAccountName = null;
                        _selectedPaymentAppId = null;
                        _selectedPaymentAppName = null;
                      });
                    },
                  ),
                ),
                const SizedBox(height: 20),
                ListTile(
                  leading: const Icon(Icons.category),
                  title: const Text('Category'),
                  trailing: Text(_selectedCategoryName ?? 'Select'),
                  onTap: () async {
                    final categories = await dbProvider.select(dbProvider.categories).get();
                    if (!mounted) return;
                    showSelectionModal<db.Category>(
                      context: context,
                      title: 'Select Category',
                      items: categories,
                      displayItem: (cat) => cat.name,
                      onItemSelected: (db.Category selected) {
                        setState(() {
                          _selectedCategoryId = selected.uuid;
                          _selectedCategoryName = selected.name;
                        });
                      },
                    );
                  },
                ),
                if (_selectedPaymentMode != 'cash') ...[
                  const SizedBox(height: 12),
                  ListTile(
                    leading: const Icon(Icons.account_balance_wallet),
                    title: const Text('Account'),
                    trailing: Text(_selectedAccountName ?? 'Select'),
                    onTap: () async {
                      List<db.Account> accounts = [];
                      if (_selectedPaymentMode == 'upi') {
                        accounts = await (dbProvider.select(dbProvider.accounts)
                              ..where((tbl) =>
                                  tbl.accountType.equals(db.AccountType.bank.index) |
                                  (tbl.accountType.equals(db.AccountType.card.index) &
                                      tbl.isUpiEnabled))) // isUpiEnabled is already a boolean expression
                            .get();
                      } else if (_selectedPaymentMode == 'card') {
                        accounts = await (dbProvider.select(dbProvider.accounts)
                              ..where((tbl) =>
                                  tbl.accountType.equals(db.AccountType.card.index)))
                            .get();
                      } else if (_selectedPaymentMode == 'bank_transfer') {
                        accounts = await (dbProvider.select(dbProvider.accounts)
                              ..where((tbl) =>
                                  tbl.accountType.equals(db.AccountType.bank.index)))
                            .get();
                      }

                      if (!mounted) return;
                      showSelectionModal<db.Account>(
                        context: context,
                        title: 'Select Account',
                        items: accounts,
                        displayItem: (acc) => acc.name,
                        onItemSelected: (db.Account selected) {
                          setState(() {
                            _selectedAccountId = selected.uuid;
                            _selectedAccountName = selected.name;
                          });
                        },
                      );
                    },
                  ),
                  if (_selectedPaymentMode == 'upi' || _selectedPaymentMode == 'card') ...[
                    const SizedBox(height: 12),
                    ListTile(
                      leading: const Icon(Icons.apps),
                      title: const Text('Payment App'),
                      trailing: Text(_selectedPaymentAppName ?? 'Select'),
                      onTap: () async {
                        final paymentApps = await dbProvider.select(dbProvider.paymentApps).get();
                        if (!mounted) return;
                        showSelectionModal<db.PaymentApp>(
                          context: context,
                          title: 'Select Payment App',
                          items: paymentApps,
                          displayItem: (app) => app.name,
                          onItemSelected: (db.PaymentApp selected) {
                            setState(() {
                              _selectedPaymentAppId = selected.uuid;
                              _selectedPaymentAppName = selected.name;
                            });
                          },
                        );
                      },
                    ),
                  ],
                ],
            ],
            
            if (_type != 'transfer') ...[
                const SizedBox(height: 12),
                TextField(
                  controller: _payeeController,
                  decoration: InputDecoration(
                    labelText: 'Payee / Merchant',
                    suffixIcon: IconButton(
                      icon: const Icon(Icons.contacts),
                      onPressed: _pickPayeeContact,
                    ),
                  ),
                ),
            ],

            const SizedBox(height: 12),
            ListTile( 
              leading: const Icon(Icons.calendar_today),
              title: const Text('Date'),
              trailing: Text("${_selectedDate.toLocal()}".split(' ')[0]),
              onTap: () async {
                final DateTime? picked = await showDatePicker(
                  context: context,
                  initialDate: _selectedDate,
                  firstDate: DateTime(2000),
                  lastDate: DateTime.now(),
                );
                if (picked != null && picked != _selectedDate) {
                  setState(() {
                    _selectedDate = picked;
                  });
                }
              },
            ),
            if (_type != 'transfer') ...[
                const SizedBox(height: 12),
                SwitchListTile(
                  title: const Text('Transaction for someone else'),
                  value: _isForOther,
                  onChanged: (v) => setState(() => _isForOther = v),
                ),
                if (_isForOther) ...[
                  ElevatedButton.icon(
                    icon: const Icon(Icons.contacts),
                    label: const Text('Pick Contact'),
                    onPressed: _pickContact,
                  ),
                  if (_selectedContact != null) Text('Selected: ${_selectedContact!.displayName}'),
                  const SizedBox(height: 8),
                  TextField(
                    decoration: const InputDecoration(labelText: 'Or enter name manually'),
                    onChanged: (v) => _manualBeneficiaryName = v,
                  ),
                ],
            ],
            const SizedBox(height: 12),
            SwitchListTile(
              title: const Text('Add EMI details'),
              value: _hasEmi,
              onChanged: (v) => setState(() => _hasEmi = v),
            ),
            if (_hasEmi) ...[
              TextField(
                controller: _principalController,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(labelText: 'Principal'),
              ),
              TextField(
                controller: _tenureController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Tenure (months)'),
              ),
              TextField(
                controller: _interestRateController,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(labelText: 'Interest Rate (%)'),
              ),
              TextField(
                controller: _processingFeeController,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(labelText: 'Processing Fee'),
              ),
              TextField(
                controller: _gstOnInterestController,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(labelText: 'GST on Interest'),
              ),
              TextField(
                controller: _gstOnFeeController,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(labelText: 'GST on Fee'),
              ),
            ],
            const SizedBox(height: 24),
            Center(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: (_selectedPaymentMode == 'upi') ? Colors.green : null,
                  foregroundColor: (_selectedPaymentMode == 'upi') ? Colors.white : null,
                ),
                onPressed: () {
                  if (_selectedPaymentMode == 'upi') {
                    if (widget.initialData?['paymentAppId'] != null) {
                       _saveTransaction(launchUpi: true); 
                    } else {
                       _saveTransaction();
                    }
                  } else {
                    _saveTransaction();
                  }
                },
                child: Text((_selectedPaymentMode == 'upi' && widget.initialData?['paymentAppId'] != null) ? 'Pay & Save' : 'Save Transaction'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
