import 'package:drift/drift.dart' as d;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ledger_zero/data/local_db.dart';
import 'package:ledger_zero/providers.dart';
import 'package:ledger_zero/shared/widgets/icon_picker.dart';
import 'package:uuid/uuid.dart';

class ManagePaymentAppsPage extends ConsumerStatefulWidget {
  const ManagePaymentAppsPage({super.key});

  @override
  ConsumerState<ManagePaymentAppsPage> createState() => _ManagePaymentAppsPageState();
}

class _ManagePaymentAppsPageState extends ConsumerState<ManagePaymentAppsPage> {
  static IconData _iconFromStr(String? iconStr) {
    if (iconStr == null) return Icons.apps;
    return IconData(int.parse(iconStr), fontFamily: 'MaterialIcons');
  }

  @override
  Widget build(BuildContext context) {
    final paymentAppsStream = ref.watch(paymentAppsStreamProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Manage Payment Apps'),
      ),
      body: paymentAppsStream.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text('Error: $err')),
        data: (paymentApps) {
          if (paymentApps.isEmpty) {
            return const Center(
              child: Text('No payment apps yet. Tap "+" to add one!'),
            );
          }
          return ListView.builder(
            itemCount: paymentApps.length,
            itemBuilder: (context, index) {
              final app = paymentApps[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                child: ListTile(
                  leading: CircleAvatar(
                    child: Icon(_iconFromStr(app.icon)),
                  ),
                  title: Text(app.name),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: Icon(Icons.edit, color: Theme.of(context).colorScheme.primary),
                        onPressed: () {
                          _showAddPaymentAppDialog(context, app: app);
                        },
                      ),
                      IconButton(
                        icon: Icon(Icons.delete, color: Theme.of(context).colorScheme.error),
                        onPressed: () {
                          _showDeleteConfirmation(context, app);
                        },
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
        onPressed: () => _showAddPaymentAppDialog(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showDeleteConfirmation(BuildContext context, PaymentApp app) {
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: const Text('Confirm Delete'),
          content: Text('Are you sure you want to delete the payment app "${app.name}"?'),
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
                (db.delete(db.paymentApps)..where((tbl) => tbl.uuid.equals(app.uuid))).go();
                Navigator.of(dialogContext).pop();
              },
            ),
          ],
        );
      },
    );
  }

  void _showAddPaymentAppDialog(BuildContext context, {PaymentApp? app}) {
    final isEditing = app != null;
    final nameController = TextEditingController(text: app?.name ?? '');
    IconData selectedIcon = app != null ? _iconFromStr(app.icon) : Icons.apps;

    final List<IconData> paymentAppIcons = [
      Icons.payment, Icons.credit_card, Icons.account_balance_wallet,
      Icons.phone_android, Icons.money, Icons.qr_code_scanner,
      Icons.attach_money, Icons.smartphone, Icons.nfc, Icons.receipt,
      Icons.shop, Icons.shopping_bag, Icons.send, Icons.compare_arrows,
    ];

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
                  children: [
                    Text(isEditing ? 'Edit Payment App' : 'Add New Payment App', style: Theme.of(context).textTheme.headlineSmall),
                    const SizedBox(height: 16),
                    TextField(
                      controller: nameController,
                      decoration: const InputDecoration(labelText: 'App Name'),
                      autofocus: true,
                    ),
                    const SizedBox(height: 16),
                    IconPicker(
                      selectedIcon: selectedIcon,
                      onIconChanged: (icon) {
                        setState(() {
                          selectedIcon = icon;
                        });
                      },
                      customIcons: paymentAppIcons,
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      child: Text(isEditing ? 'Save Changes' : 'Save'),
                      onPressed: () async {
                        final name = nameController.text;
                        if (name.isNotEmpty) {
                          final db = ref.read(databaseProvider);
                          final companion = PaymentAppsCompanion(
                            name: d.Value(name),
                            icon: d.Value(selectedIcon.codePoint.toString()),
                          );

                          if (isEditing) {
                            await (db.update(db.paymentApps)..where((tbl) => tbl.uuid.equals(app.uuid))).write(companion);
                          } else {
                            await db.into(db.paymentApps).insert(companion.copyWith(uuid: d.Value(const Uuid().v4())));
                          }
                          if (mounted) {
                            Navigator.of(context).pop();
                          }
                        }
                      },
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