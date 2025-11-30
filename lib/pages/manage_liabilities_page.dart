import 'package:drift/drift.dart' as d;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ledger_zero/data/local_db.dart';
import 'package:ledger_zero/providers.dart';
import 'package:uuid/uuid.dart';


class ManageLiabilitiesPage extends ConsumerStatefulWidget {
  const ManageLiabilitiesPage({super.key});

  @override
  ConsumerState<ManageLiabilitiesPage> createState() => _ManageLiabilitiesPageState();
}

class _ManageLiabilitiesPageState extends ConsumerState<ManageLiabilitiesPage> {
  @override
  Widget build(BuildContext context) {
    final liabilitiesStream = ref.watch(liabilitiesStreamProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Manage Liabilities'),
      ),
      body: liabilitiesStream.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text('Error: $err')),
        data: (liabilities) {
          if (liabilities.isEmpty) {
            return const Center(
              child: Text('No liabilities yet. Tap "+" to add one!'),
            );
          }
          return ListView.builder(
            itemCount: liabilities.length,
            itemBuilder: (context, index) {
              final liability = liabilities[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                child: ListTile(
                  title: Text(liability.name),
                  subtitle: Text(
                    'Type: ${liability.liabilityType.toString().split('.').last.toUpperCase()}'
                    '${liability.interestRate != null ? ' | ${liability.interestRate}%' : ''}'
                    '${liability.tenureDays != null ? ' | ${liability.tenureDays} days' : ''}'
                  ),
                  trailing: Text(
                    '${ref.watch(currencySymbolProvider)}${liability.principalAmount?.toStringAsFixed(2) ?? '0.00'}',
                    style: const TextStyle(
                      color: Colors.red,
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
        onPressed: () => _showAddLiabilityDialog(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showAddLiabilityDialog(BuildContext context) {
    final nameController = TextEditingController();
    final principalAmountController = TextEditingController();
    final interestRateController = TextEditingController();
    final yearsController = TextEditingController(text: '0');
    final monthsController = TextEditingController(text: '0');
    final daysController = TextEditingController(text: '0');
    final emiAmountController = TextEditingController();
    final processingFeeController = TextEditingController();
    final gstProcessingFeeController = TextEditingController();
    final gstInterestController = TextEditingController();
    

     
    LiabilityType selectedLiabilityType = LiabilityType.loan;
    String? selectedLinkedAccountId;
    DateTime? selectedStartDate = DateTime.now();
    bool setReminder = false;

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

                return Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Add New Liability', style: Theme.of(context).textTheme.headlineSmall),
                    const SizedBox(height: 16),
                    TextField(
                      controller: nameController,
                      decoration: const InputDecoration(labelText: 'Liability Name'),
                      autofocus: true,
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<LiabilityType>(
                      initialValue: selectedLiabilityType,
                      decoration: const InputDecoration(labelText: 'Liability Type'),
                      items: LiabilityType.values
                          .map((type) => DropdownMenuItem(
                                value: type,
                                child: Text(type.toString().split('.').last.toUpperCase()),
                              ))
                          .toList(),
                      onChanged: (value) {
                        if (value != null) {
                          setState(() {
                            selectedLiabilityType = value;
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
                      controller: principalAmountController,
                      decoration: const InputDecoration(labelText: 'Principal Amount'),
                      keyboardType: TextInputType.number,
                    ),
                    if (selectedLiabilityType == LiabilityType.loan || selectedLiabilityType == LiabilityType.emi) ...[
                      const SizedBox(height: 12),
                      TextField(
                        controller: interestRateController,
                        decoration: const InputDecoration(labelText: 'Interest Rate (%)'),
                        keyboardType: TextInputType.numberWithOptions(decimal: true),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: gstInterestController,
                        decoration: const InputDecoration(labelText: 'GST on Interest (%)'), // New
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
                      
                      const SizedBox(height: 12),
                      TextField(
                        controller: processingFeeController,
                        decoration: const InputDecoration(labelText: 'Processing Fee (Amount)'), // New
                        keyboardType: TextInputType.number,
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: gstProcessingFeeController,
                        decoration: const InputDecoration(labelText: 'GST on Processing Fee (%)'), // New
                        keyboardType: TextInputType.numberWithOptions(decimal: true),
                      ),

                      const SizedBox(height: 12),
                      TextField(
                        controller: emiAmountController,
                        decoration: const InputDecoration(labelText: 'EMI Amount (Optional)'),
                        keyboardType: TextInputType.number,
                      ),
                    ],
                    const SizedBox(height: 12),
                    ListTile(
                      title: const Text('Start Date'),
                      subtitle: Text(selectedStartDate != null ? "${(selectedStartDate!).toLocal()}".split(' ')[0] : 'Select Date'),
                      trailing: const Icon(Icons.calendar_today),
                      onTap: () async {
                        final DateTime? picked = await showDatePicker(
                          context: context,
                          initialDate: DateTime.now(),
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
                        TextButton(
                          child: const Text('Cancel'),
                          onPressed: () => Navigator.of(context).pop(),
                        ),
                        ElevatedButton(
                          child: const Text('Save Liability'),
                          onPressed: () async {
                            final name = nameController.text;
                            final principalAmount = double.tryParse(principalAmountController.text);
                            final interestRate = double.tryParse(interestRateController.text);
                            
                            int tenureDays = 0;
                            if (yearsController.text.isNotEmpty) tenureDays += (int.tryParse(yearsController.text) ?? 0) * 365;
                            if (monthsController.text.isNotEmpty) tenureDays += (int.tryParse(monthsController.text) ?? 0) * 30;
                            if (daysController.text.isNotEmpty) tenureDays += int.tryParse(daysController.text) ?? 0;

                            final emiAmount = double.tryParse(emiAmountController.text);
                            
                            final processingFee = double.tryParse(processingFeeController.text);
                            final gstOnPF = double.tryParse(gstProcessingFeeController.text);
                            final gstOnInt = double.tryParse(gstInterestController.text);

                            if (name.isNotEmpty) {
                              final db = ref.read(databaseProvider);
                              final uuid = const Uuid().v4();
                              await db.into(db.liabilities).insert(LiabilitiesCompanion.insert(
                                    uuid: uuid,
                                    name: name,
                                    liabilityType: selectedLiabilityType,
                                    linkedAccountId: d.Value(selectedLinkedAccountId),
                                    principalAmount: d.Value(principalAmount),
                                    interestRate: d.Value(interestRate),
                                    tenureDays: d.Value(tenureDays > 0 ? tenureDays : null),
                                    emiAmount: d.Value(emiAmount),
                                    startDate: d.Value(selectedStartDate),
                                    processingFee: d.Value(processingFee), // New
                                    gstOnProcessingFee: d.Value(gstOnPF), // New
                                    gstOnInterest: d.Value(gstOnInt), // New
                                  ));
                                  
                              if (setReminder && selectedStartDate != null) {
                                final notificationService = ref.read(notificationServiceProvider);
                                await notificationService.scheduleMonthlyNotification(
                                  id: uuid.hashCode, 
                                  title: 'EMI Reminder: $name',
                                  body: 'EMI for $name is due today.',
                                  dayOfMonth: selectedStartDate!.day,
                                  hour: 10, // 10 AM
                                  minute: 0,
                                );
                              }

                              if (mounted) { // Add mounted check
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
