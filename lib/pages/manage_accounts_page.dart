import 'package:drift/drift.dart' as d;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ledger_zero/data/local_db.dart';
import 'package:ledger_zero/providers.dart';
import 'package:uuid/uuid.dart';


class ManageAccountsPage extends ConsumerStatefulWidget {
  const ManageAccountsPage({super.key});

  @override
  ConsumerState<ManageAccountsPage> createState() => _ManageAccountsPageState();
}

class _ManageAccountsPageState extends ConsumerState<ManageAccountsPage> {
  @override
  Widget build(BuildContext context) {
    final accountsStream = ref.watch(accountsStreamProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Manage Accounts'),
      ),
      body: accountsStream.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text('Error: $err')),
        data: (accounts) {
          if (accounts.isEmpty) {
            return const Center(
              child: Text('No accounts yet. Tap "+" to add one!'),
            );
          }
          return ListView.builder(
            itemCount: accounts.length,
            itemBuilder: (context, index) {
              final account = accounts[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                child: ListTile(
                  title: Text(account.name),
                  subtitle: Text(
                    'Type: ${account.accountType.toString().split('.').last}'
                    '${account.accountNumber != null ? ' | A/C: ${account.accountNumber}' : ''}'
                    '${account.bankName != null ? ' | Bank: ${account.bankName}' : ''}'
                    '${account.creditLimit != null ? ' | Limit: ${ref.watch(currencySymbolProvider)}${account.creditLimit!.toStringAsFixed(2)}' : ''}',
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: Icon(Icons.edit, color: Theme.of(context).colorScheme.primary),
                        onPressed: () {
                          _showAddAccountDialog(context, account: account);
                        },
                      ),
                      IconButton(
                        icon: Icon(Icons.delete, color: Theme.of(context).colorScheme.error),
                        onPressed: () {
                          _showDeleteConfirmation(context, account);
                        },
                      ),
                      Text(
                        '${ref.watch(currencySymbolProvider)}${account.balance.toStringAsFixed(2)}',
                        style: TextStyle(
                          color: account.balance >= 0 ? Colors.green : Colors.red,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddAccountDialog(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showDeleteConfirmation(BuildContext context, Account account) {
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: const Text('Confirm Delete'),
          content: Text('Are you sure you want to delete the account "${account.name}"? This action cannot be undone.'),
          actions: <Widget>[
            TextButton(
              child: const Text('Cancel'),
              onPressed: () {
                Navigator.of(dialogContext).pop(); 
              },
            ),
            TextButton(
              child: Text('Delete', style: TextStyle(color: Theme.of(context).colorScheme.error)),
              onPressed: () {
                final db = ref.read(databaseProvider);
                (db.delete(db.accounts)..where((tbl) => tbl.uuid.equals(account.uuid))).go();
                Navigator.of(dialogContext).pop(); 
              },
            ),
          ],
        );
      },
    );
  }

  void _showAddAccountDialog(BuildContext context, {Account? account}) {
    final isEditing = account != null;
    final nameController = TextEditingController(text: account?.name ?? '');
    final balanceController = TextEditingController(text: account?.balance.toString() ?? '');
    final accountNumberController = TextEditingController(text: account?.accountNumber ?? '');
    final bankNameController = TextEditingController(text: account?.bankName ?? '');
    final creditLimitController = TextEditingController(text: account?.creditLimit?.toString() ?? '');
    final cardNetworkController = TextEditingController(text: account?.cardNetwork ?? '');

    AccountType selectedType = account?.accountType ?? AccountType.bank;
    bool isUpiEnabled = account?.isUpiEnabled ?? false;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom,
                left: 16,
                right: 16,
                top: 16,
              ),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      isEditing ? 'Edit Account' : 'Add New Account',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: nameController,
                      decoration: const InputDecoration(labelText: 'Account Name'),
                      autofocus: true,
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<AccountType>(
                      initialValue: selectedType,
                      decoration: const InputDecoration(labelText: 'Account Type'),
                      items: AccountType.values
                          .map((type) => DropdownMenuItem(
                                value: type,
                                child: Text(type.toString().split('.').last.toUpperCase()),
                              ))
                          .toList(),
                      onChanged: (value) {
                        if (value != null) {
                          setState(() {
                            selectedType = value;
                          });
                        }
                      },
                    ),
                    const SizedBox(height: 12),
                    if (selectedType == AccountType.bank) ...[
                      TextField(
                        controller: accountNumberController,
                        decoration: const InputDecoration(labelText: 'Account Number'),
                        keyboardType: TextInputType.number,
                      ),
                      TextField(
                        controller: bankNameController,
                        decoration: const InputDecoration(labelText: 'Bank Name'),
                      ),
                      TextField(
                        controller: balanceController,
                        decoration: const InputDecoration(labelText: 'Current Balance'),
                        keyboardType: TextInputType.number,
                      ),
                    ],
                    if (selectedType == AccountType.card) ...[
                      TextField(
                        controller: creditLimitController,
                        decoration: const InputDecoration(labelText: 'Credit Limit'),
                        keyboardType: TextInputType.number,
                      ),
                      TextField(
                        controller: cardNetworkController,
                        decoration: const InputDecoration(labelText: 'Card Network (e.g., Visa, Mastercard)'),
                      ),
                      SwitchListTile(
                        title: const Text('UPI Enabled'),
                        value: isUpiEnabled,
                        onChanged: (value) {
                          setState(() {
                            isUpiEnabled = value;
                          });
                        },
                      ),
                    ],
                    if (selectedType == AccountType.wallet || selectedType == AccountType.cash) ...[
                      TextField(
                        controller: balanceController,
                        decoration: const InputDecoration(labelText: 'Current Balance'),
                        keyboardType: TextInputType.number,
                      ),
                    ],
                    const SizedBox(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                          child: const Text('Cancel'),
                          onPressed: () => Navigator.of(context).pop(),
                        ),
                        ElevatedButton(
                          child: const Text('Save'),
                          onPressed: () async {
                            final name = nameController.text;
                            final balance = double.tryParse(balanceController.text) ?? 0.0;
                            final creditLimit = double.tryParse(creditLimitController.text) ?? 0.0;
                            
                            if (name.isNotEmpty) {
                              final db = ref.read(databaseProvider);
                              final companion = AccountsCompanion(
                                name: d.Value(name),
                                accountType: d.Value(selectedType),
                                balance: d.Value(balance),
                                accountNumber: d.Value(accountNumberController.text.isNotEmpty ? accountNumberController.text : null),
                                bankName: d.Value(bankNameController.text.isNotEmpty ? bankNameController.text : null),
                                creditLimit: d.Value(creditLimitController.text.isNotEmpty ? creditLimit : null),
                                cardNetwork: d.Value(cardNetworkController.text.isNotEmpty ? cardNetworkController.text : null),
                                isUpiEnabled: d.Value(isUpiEnabled),
                              );

                              if (isEditing) {
                                await (db.update(db.accounts)..where((tbl) => tbl.uuid.equals(account.uuid))).write(companion);
                              } else {
                                await db.into(db.accounts).insert(companion.copyWith(uuid: d.Value(const Uuid().v4())));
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
                ),
              ),
            );
          },
        );
      },
    );
  }
}
