import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:drift/drift.dart' hide Column;
import 'package:ledger_zero/data/local_db.dart' as db;
import 'package:ledger_zero/providers.dart';
import 'package:uuid/uuid.dart';

class ManageBanksPage extends ConsumerStatefulWidget {
  const ManageBanksPage({super.key});

  @override
  ConsumerState<ManageBanksPage> createState() => _ManageBanksPageState();
}

class _ManageBanksPageState extends ConsumerState<ManageBanksPage> {
  @override
  Widget build(BuildContext context) {
    final database = ref.watch(databaseProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Manage Banks'),
      ),
      body: StreamBuilder<List<db.BankEntity>>(
        stream: database.select(database.bankEntities).watch(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final banks = snapshot.data!;

          if (banks.isEmpty) {
            return const Center(child: Text('No banks found. Add one using the + button.'));
          }

          return ListView.builder(
            itemCount: banks.length,
            itemBuilder: (context, index) {
              final bank = banks[index];
              return Dismissible(
                key: Key(bank.uuid),
                background: Container(color: Colors.red),
                onDismissed: (direction) async {
                  await (database.delete(database.bankEntities)..where((tbl) => tbl.uuid.equals(bank.uuid))).go();
                  if (mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('${bank.name} deleted')));
                  }
                },
                child: SwitchListTile(
                  title: Text(bank.name),
                  subtitle: Text('Sender: ${bank.senderIdPattern}'),
                  value: bank.isEnabled,
                  onChanged: (bool value) async {
                    await (database.update(database.bankEntities)..where((tbl) => tbl.uuid.equals(bank.uuid)))
                        .write(db.BankEntitiesCompanion(isEnabled: Value(value)));
                  },
                  secondary: IconButton(
                    icon: const Icon(Icons.edit),
                    onPressed: () => _showAddEditDialog(context, bank),
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddEditDialog(context, null),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showAddEditDialog(BuildContext context, db.BankEntity? bank) async {
    final nameController = TextEditingController(text: bank?.name ?? '');
    final senderController = TextEditingController(text: bank?.senderIdPattern ?? '');
    final database = ref.read(databaseProvider); // Access ref here

    final accounts = await database.select(database.accounts).get();
    String? selectedAccountId = bank?.linkedAccountId;

    if (!mounted) return;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) {
          return Padding(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom,
              left: 16,
              right: 16,
              top: 16,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  bank == null ? 'Add Bank' : 'Edit Bank',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(labelText: 'Bank Name'),
                ),
                TextField(
                  controller: senderController,
                  decoration: const InputDecoration(labelText: 'Sender ID Pattern (Regex)'),
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<String>(
                  decoration: const InputDecoration(labelText: 'Link to Account (Optional)'),
                  initialValue: selectedAccountId,
                  items: [
                    const DropdownMenuItem<String>(value: null, child: Text('None')),
                    ...accounts.map((acc) => DropdownMenuItem(
                      value: acc.uuid,
                      child: Text(acc.name),
                    )),
                  ],
                  onChanged: (value) {
                    setState(() {
                      selectedAccountId = value;
                    });
                  },
                ),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Cancel'),
                    ),
                    ElevatedButton(
                      onPressed: () async {
                        if (nameController.text.isNotEmpty && senderController.text.isNotEmpty) {
                          if (bank == null) {
                            await database.into(database.bankEntities).insert(
                              db.BankEntitiesCompanion.insert(
                                uuid: const Uuid().v4(),
                                name: nameController.text,
                                senderIdPattern: senderController.text,
                                isEnabled: const Value(true),
                                linkedAccountId: Value(selectedAccountId),
                              ),
                            );
                          } else {
                            await (database.update(database.bankEntities)..where((tbl) => tbl.uuid.equals(bank.uuid))).write(
                              db.BankEntitiesCompanion(
                                name: Value(nameController.text),
                                senderIdPattern: Value(senderController.text),
                                linkedAccountId: Value(selectedAccountId),
                              ),
                            );
                          }
                          if (mounted) Navigator.pop(context);
                        }
                      },
                      child: const Text('Save'),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
              ],
            ),
          );
        },
      ),
    );
  }
}
