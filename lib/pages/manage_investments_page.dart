import 'package:drift/drift.dart' as d;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ledger_zero/data/local_db.dart';
import 'package:ledger_zero/providers.dart';
import 'package:uuid/uuid.dart';


class ManageInvestmentsPage extends ConsumerStatefulWidget {
  const ManageInvestmentsPage({super.key});

  @override
  ConsumerState<ManageInvestmentsPage> createState() => _ManageInvestmentsPageState();
}

class _ManageInvestmentsPageState extends ConsumerState<ManageInvestmentsPage> {
  @override
  Widget build(BuildContext context) {
    final investmentsStream = ref.watch(investmentsStreamProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Manage Investments'),
      ),
      body: investmentsStream.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text('Error: $err')),
        data: (investments) {
          if (investments.isEmpty) {
            return const Center(
              child: Text('No investments yet. Tap "+" to add one!'),
            );
          }
          return ListView.builder(
            itemCount: investments.length,
            itemBuilder: (context, index) {
              final investment = investments[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                child: ListTile(
                  title: Text(investment.name),
                  subtitle: Text(
                    'Type: ${investment.investmentType.toString().split('.').last.toUpperCase()}'
                    '${investment.interestRate != null ? ' | ${investment.interestRate}%' : ''}'
                    '${investment.tenureDays != null ? ' | ${investment.tenureDays} days' : ''}',
                  ),
                  trailing: Text(
                    '${ref.watch(currencySymbolProvider)}${investment.currentValue?.toStringAsFixed(2) ?? investment.initialAmount?.toStringAsFixed(2) ?? '0.00'}',
                    style: const TextStyle(
                      color: Colors.blue,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddInvestmentDialog(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showAddInvestmentDialog(BuildContext context) {
    final nameController = TextEditingController();
    final initialAmountController = TextEditingController();
    final currentValueController = TextEditingController();

    final interestRateController = TextEditingController();
    final yearsController = TextEditingController(text: '0');
    final monthsController = TextEditingController(text: '0');
    final daysController = TextEditingController(text: '0');
     
    InvestmentType selectedInvestmentType = InvestmentType.stock;
    String? selectedLinkedAccountId;
    bool isSIP = false;
    bool setReminder = false; 
    DateTime? selectedStartDate = DateTime.now();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
            left: 16,
            right: 16,
            top: 16,
          ),
          child: SingleChildScrollView(
            child: StatefulBuilder(
              builder: (context, setState) {
                final accountsAsync = ref.watch(accountsStreamProvider);
                
                DateTime? maturityDate;
                if (selectedStartDate != null) {
                  int years = int.tryParse(yearsController.text) ?? 0;
                  int months = int.tryParse(monthsController.text) ?? 0;
                  int days = int.tryParse(daysController.text) ?? 0;
                  if (years > 0 || months > 0 || days > 0) {
                    maturityDate = DateTime(
                      selectedStartDate!.year + years, 
                      selectedStartDate!.month + months, 
                      selectedStartDate!.day + days
                    );
                  }
                }
                 
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Add New Investment', style: Theme.of(context).textTheme.headlineSmall),
                    const SizedBox(height: 16),
                    TextField(
                      controller: nameController,
                      decoration: const InputDecoration(labelText: 'Investment Name'),
                      autofocus: true,
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<InvestmentType>(
                      initialValue: selectedInvestmentType,
                      decoration: const InputDecoration(labelText: 'Investment Type'),
                      items: InvestmentType.values
                          .map((type) => DropdownMenuItem(
                                value: type,
                                child: Text(type.toString().split('.').last.toUpperCase()),
                              ))
                          .toList(),
                      onChanged: (value) {
                        if (value != null) {
                          setState(() {
                            selectedInvestmentType = value;
                          });
                        }
                      },
                    ),
                    const SizedBox(height: 12),
                    accountsAsync.when(
                      data: (accounts) {
                        return DropdownButtonFormField<String>(
                          initialValue: selectedLinkedAccountId,
                          decoration: const InputDecoration(labelText: 'Linked Account (Optional)'),
                          items: accounts
                              .map((acc) => DropdownMenuItem(value: acc.uuid, child: Text(acc.name)))
                              .toList(),
                          onChanged: (value) {
                            setState(() {
                              selectedLinkedAccountId = value;
                            });
                          },
                        );
                      },
                      loading: () => const LinearProgressIndicator(),
                      error: (e, s) => Text('Error loading accounts: $e'),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: initialAmountController,
                      decoration: const InputDecoration(labelText: 'Initial Amount/Principal'),
                      keyboardType: TextInputType.number,
                    ),
                    
                    if (selectedInvestmentType == InvestmentType.fd || selectedInvestmentType == InvestmentType.rd) ...[
                       const SizedBox(height: 12),
                       TextField(
                        controller: interestRateController,
                        decoration: const InputDecoration(labelText: 'Interest Rate (%)'),
                        keyboardType: TextInputType.numberWithOptions(decimal: true),
                      ),
                      const SizedBox(height: 12),
                      Text("Tenure", style: Theme.of(context).textTheme.titleSmall),
                      Row(
                        children: [
                          Expanded(child: TextField(controller: yearsController, decoration: const InputDecoration(labelText: 'Years'), keyboardType: TextInputType.number, onChanged: (_) => setState(() {}))),
                          const SizedBox(width: 8),
                          Expanded(child: TextField(controller: monthsController, decoration: const InputDecoration(labelText: 'Months'), keyboardType: TextInputType.number, onChanged: (_) => setState(() {}))),
                          const SizedBox(width: 8),
                          Expanded(child: TextField(controller: daysController, decoration: const InputDecoration(labelText: 'Days'), keyboardType: TextInputType.number, onChanged: (_) => setState(() {}))),
                        ],
                      ),
                    ],

                    const SizedBox(height: 12),
                    ListTile(
                      title: const Text('Start Date'),
                      subtitle: Text(selectedStartDate != null ? "${selectedStartDate!.toLocal()}".split(' ')[0] : 'Select Date'),
                      trailing: const Icon(Icons.calendar_today),
                      onTap: () async {
                        final DateTime? picked = await showDatePicker(
                          context: context,
                          initialDate: selectedStartDate ?? DateTime.now(),
                          firstDate: DateTime(2000),
                          lastDate: DateTime(2101),
                        );
                        if (picked != null) {
                          setState(() {
                            selectedStartDate = picked;
                          });
                        }
                      },
                    ),
                    
                    if (maturityDate != null)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
                        child: Text(
                          "Maturity Date: ${maturityDate.toLocal()}".split(' ')[0],
                          style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
                        ),
                      ),

                    if (selectedInvestmentType == InvestmentType.mutualFund || selectedInvestmentType == InvestmentType.sip)
                      SwitchListTile(
                        title: const Text('Is SIP?'),
                        value: isSIP,
                        onChanged: (bool value) {
                          setState(() {
                            isSIP = value;
                          });
                        },
                      ),
                      
                    SwitchListTile(
                      title: const Text('Set Monthly Reminder'),
                      subtitle: const Text('Remind me on this date every month'),
                      value: setReminder,
                      onChanged: (bool value) {
                        setState(() {
                          setReminder = value;
                        });
                      },
                    ),

                    const SizedBox(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
                        ElevatedButton(
                          child: const Text('Save Investment'),
                          onPressed: () async {
                            final name = nameController.text;
                            final initialAmount = double.tryParse(initialAmountController.text);
                            final currentValue = double.tryParse(currentValueController.text);
                            final interestRate = double.tryParse(interestRateController.text);
                            
                            int tenureDays = 0;
                            if (yearsController.text.isNotEmpty) tenureDays += (int.tryParse(yearsController.text) ?? 0) * 365;
                            if (monthsController.text.isNotEmpty) tenureDays += (int.tryParse(monthsController.text) ?? 0) * 30;
                            if (daysController.text.isNotEmpty) tenureDays += int.tryParse(daysController.text) ?? 0;

                            if (name.isNotEmpty) {
                              final db = ref.read(databaseProvider);
                              final uuid = const Uuid().v4();
                              await db.into(db.investments).insert(InvestmentsCompanion.insert(
                                    uuid: uuid,
                                    name: name,
                                    investmentType: selectedInvestmentType,
                                    linkedAccountId: d.Value(selectedLinkedAccountId),
                                    initialAmount: d.Value(initialAmount),
                                    currentValue: d.Value(currentValue),
                                    startDate: d.Value(selectedStartDate),
                                    isSIP: d.Value(isSIP),
                                    interestRate: d.Value(interestRate),
                                    tenureDays: d.Value(tenureDays > 0 ? tenureDays : null),
                                ));
                                
                                if (setReminder && selectedStartDate != null) {
                                  final notificationService = ref.read(notificationServiceProvider);
                                  await notificationService.scheduleMonthlyNotification(
                                    id: uuid.hashCode, 
                                    title: 'Investment Reminder: $name',
                                    body: 'It\'s time for your $name investment.',
                                    dayOfMonth: selectedStartDate!.day,
                                    hour: 10, 
                                    minute: 0,
                                  );
                                }

                                if (mounted) {
                                  Navigator.of(context).pop();
                                }
                              }
                          },
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                  ],
                );
              },
            ),
          ),
        );
      },
    );
  }
}
