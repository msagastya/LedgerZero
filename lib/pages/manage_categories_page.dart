import 'package:drift/drift.dart' as d;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ledger_zero/data/local_db.dart';
import 'package:ledger_zero/providers.dart';
import 'package:ledger_zero/shared/widgets/icon_picker.dart';
import 'package:uuid/uuid.dart';


class ManageCategoriesPage extends ConsumerStatefulWidget {
  const ManageCategoriesPage({super.key});

  @override
  ConsumerState<ManageCategoriesPage> createState() => _ManageCategoriesPageState();
}

class _ManageCategoriesPageState extends ConsumerState<ManageCategoriesPage> {
  // Helper to convert string to IconData
  static IconData _iconFromStr(String? iconStr) {
    if (iconStr == null) return Icons.category;
    return IconData(int.parse(iconStr), fontFamily: 'MaterialIcons');
  }

  @override
  Widget build(BuildContext context) {
    final categoriesStream = ref.watch(categoriesStreamProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Manage Categories'),
      ),
      body: categoriesStream.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text('Error: $err')),
        data: (categories) {
          if (categories.isEmpty) {
            return const Center(
              child: Text('No categories yet. Tap "+" to add one!'),
            );
          }
          return ListView.builder(
            padding: const EdgeInsets.all(8.0),
            itemCount: categories.length,
            itemBuilder: (context, index) {
              final category = categories[index];
              return Card(
                elevation: 2,
                margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
                child: ListTile(
                  leading: CircleAvatar(
                    child: Icon(_iconFromStr(category.icon)),
                  ),
                  title: Text(category.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: category.budgetLimit != null 
                      ? Text('Budget: ${ref.watch(currencySymbolProvider)}${category.budgetLimit!.toStringAsFixed(0)}') 
                      : null,
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: Icon(Icons.edit, color: Theme.of(context).colorScheme.primary),
                        onPressed: () => _showAddOrEditCategorySheet(context, category: category),
                      ),
                      IconButton(
                        icon: Icon(Icons.delete, color: Theme.of(context).colorScheme.error),
                        onPressed: () => _showDeleteConfirmation(context, category),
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
        onPressed: () => _showAddOrEditCategorySheet(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showDeleteConfirmation(BuildContext context, Category category) {
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: const Text('Confirm Delete'),
          content: Text('Are you sure you want to delete the category "${category.name}"?'),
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
                (db.delete(db.categories)..where((tbl) => tbl.uuid.equals(category.uuid))).go();
                Navigator.of(dialogContext).pop();
              },
            ),
          ],
        );
      },
    );
  }

  void _showAddOrEditCategorySheet(BuildContext context, {Category? category}) {
    final isEditing = category != null;
    final nameController = TextEditingController(text: category?.name ?? '');
    final budgetController = TextEditingController(text: category?.budgetLimit?.toStringAsFixed(0) ?? '');
    IconData selectedIcon = category != null ? _iconFromStr(category.icon) : Icons.category;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return Padding(
              padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom, left: 16, right: 16, top: 16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(isEditing ? 'Edit Category' : 'Add New Category', style: Theme.of(context).textTheme.headlineSmall),
                  const SizedBox(height: 16),
                  TextField(
                    controller: nameController,
                    decoration: const InputDecoration(labelText: 'Category Name'),
                    autofocus: true,
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: budgetController,
                    decoration: const InputDecoration(labelText: 'Monthly Budget Limit'),
                    keyboardType: TextInputType.number,
                  ),
                  const SizedBox(height: 16),
                  IconPicker(
                    selectedIcon: selectedIcon,
                    onIconChanged: (icon) => setState(() => selectedIcon = icon), // Use setState
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    child: Text(isEditing ? 'Save Changes' : 'Save'),
                    onPressed: () async {
                      final name = nameController.text;
                      final budget = double.tryParse(budgetController.text);
                      
                      if (name.isNotEmpty) {
                        final db = ref.read(databaseProvider);
                        final companion = CategoriesCompanion(
                          name: d.Value(name),
                          icon: d.Value(selectedIcon.codePoint.toString()),
                          type: d.Value(category?.type ?? 'expense'), // Preserve type on edit
                          budgetLimit: d.Value(budget),
                        );

                        if (isEditing) {
                          await (db.update(db.categories)..where((tbl) => tbl.uuid.equals(category.uuid))).write(companion);
                        } else {
                          await db.into(db.categories).insert(companion.copyWith(uuid: d.Value(const Uuid().v4())));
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
            );
          },
        );
      },
    );
  }
}