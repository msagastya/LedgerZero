import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:ledger_zero/data/local_db.dart'; 
import 'package:ledger_zero/providers.dart';


class AllTransactionsPage extends ConsumerStatefulWidget {
  const AllTransactionsPage({super.key});

  @override
  ConsumerState<AllTransactionsPage> createState() => _AllTransactionsPageState();
}

class _AllTransactionsPageState extends ConsumerState<AllTransactionsPage> {
  void _showFilterSheet(BuildContext context) {
    final currentFilter = ref.read(transactionFilterProvider);
    
    DateTimeRange? dateRange = currentFilter.dateRange;
    List<String> selectedCategories = List.from(currentFilter.categoryIds ?? []);
    List<String> selectedAccounts = List.from(currentFilter.accountIds ?? []);
    final payeeController = TextEditingController(text: currentFilter.payee);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            final categoriesAsync = ref.watch(categoriesStreamProvider);
            final accountsAsync = ref.watch(accountsStreamProvider);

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
                    Text('Filter Transactions', style: Theme.of(context).textTheme.titleLarge),
                    const SizedBox(height: 16),
                    
                    // Date Range
                    ListTile(
                      title: const Text('Date Range'),
                      subtitle: Text(dateRange != null 
                        ? '${dateRange!.start.toLocal().toString().split(' ')[0]} - ${dateRange!.end.toLocal().toString().split(' ')[0]}' 
                        : 'All Time'),
                      trailing: const Icon(Icons.calendar_today),
                      onTap: () async {
                        final picked = await showDateRangePicker(
                          context: context,
                          firstDate: DateTime(2000),
                          lastDate: DateTime.now(),
                          initialDateRange: dateRange,
                        );
                        if (picked != null) {
                          setState(() => dateRange = picked);
                        }
                      },
                    ),
                    const Divider(),
                    
                    // Payee
                    FutureBuilder<List<String>>(
                      future: ref.read(databaseProvider).getAllPayees(),
                      builder: (context, snapshot) {
                        if (!snapshot.hasData) return const SizedBox.shrink();
                        final payees = snapshot.data!;
                        
                        String? selectedPayee = payees.contains(payeeController.text) ? payeeController.text : null;

                        return DropdownButtonFormField<String>(
                          initialValue: selectedPayee,
                          decoration: const InputDecoration(labelText: 'Payee / Party (Whom we gave)'),
                          items: [
                            const DropdownMenuItem<String>(value: null, child: Text('Any')),
                            ...payees.map((p) => DropdownMenuItem(value: p, child: Text(p))),
                          ],
                          onChanged: (value) {
                            setState(() {
                              selectedPayee = value;
                              payeeController.text = value ?? '';
                            });
                          },
                        );
                      },
                    ),
                    const SizedBox(height: 16),

                    // Categories
                    ExpansionTile(
                      title: const Text('Categories'),
                      children: [
                        categoriesAsync.when(
                          data: (categories) => Wrap(
                            spacing: 8,
                            children: categories.map((cat) {
                              final isSelected = selectedCategories.contains(cat.uuid);
                              return FilterChip(
                                label: Text(cat.name),
                                selected: isSelected,
                                onSelected: (v) {
                                  setState(() {
                                    if (v) {
                                      selectedCategories.add(cat.uuid);
                                    } else {
                                      selectedCategories.remove(cat.uuid);
                                    }
                                  });
                                },
                              );
                            }).toList(),
                          ),
                          loading: () => const LinearProgressIndicator(),
                          error: (_,__) => const SizedBox(),
                        ),
                      ],
                    ),

                    // Accounts
                    ExpansionTile(
                      title: const Text('Accounts'),
                      children: [
                        accountsAsync.when(
                          data: (accounts) => Wrap(
                            spacing: 8,
                            children: accounts.map((acc) {
                              final isSelected = selectedAccounts.contains(acc.uuid);
                              return FilterChip(
                                label: Text(acc.name),
                                selected: isSelected,
                                onSelected: (v) {
                                  setState(() {
                                    if (v) {
                                      selectedAccounts.add(acc.uuid);
                                    } else {
                                      selectedAccounts.remove(acc.uuid);
                                    }
                                  });
                                },
                              );
                            }).toList(),
                          ),
                          loading: () => const LinearProgressIndicator(),
                          error: (_,__) => const SizedBox(),
                        ),
                      ],
                    ),

                    const SizedBox(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        TextButton(
                          onPressed: () {
                            // Reset
                            ref.read(transactionFilterProvider.notifier).state = TransactionFilter();
                            Navigator.pop(context);
                          }, 
                          child: const Text('Reset'),
                        ),
                        ElevatedButton(
                          onPressed: () {
                            // Apply
                            ref.read(transactionFilterProvider.notifier).state = TransactionFilter(
                              dateRange: dateRange,
                              categoryIds: selectedCategories.isNotEmpty ? selectedCategories : null,
                              accountIds: selectedAccounts.isNotEmpty ? selectedAccounts : null,
                              payee: payeeController.text.isNotEmpty ? payeeController.text : null,
                            );
                            Navigator.pop(context);
                          },
                          child: const Text('Apply Filters'),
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

  @override
  Widget build(BuildContext context) {
    final transactionsAsync = ref.watch(allTransactionsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('All Transactions'),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: () => _showFilterSheet(context),
          ),
        ],
      ),
      body: transactionsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text('Error: $err')),
        data: (transactions) {
          if (transactions.isEmpty) {
            return const Center(
              child: Text('No transactions found for the selected filters.'),
            );
          }
          return AnimationLimiter(
            child: ListView.builder(
              itemCount: transactions.length,
              itemBuilder: (context, index) {
                final t = transactions[index];
                final isExpense = t.transaction.type == 'expense';
                final color = isExpense ? Colors.red : Colors.green;
                final icon = isExpense ? Icons.arrow_downward : Icons.arrow_upward;

                return AnimationConfiguration.staggeredList(
                  position: index,
                  duration: const Duration(milliseconds: 375),
                  child: SlideAnimation(
                    verticalOffset: 50.0,
                    child: FadeInAnimation(
                      child: Dismissible(
                        key: Key(t.transaction.uuid),
                        direction: DismissDirection.endToStart,
                        confirmDismiss: (direction) async {
                          return await showDialog(
                            context: context,
                            builder: (BuildContext context) {
                              return AlertDialog(
                                title: const Text("Confirm"),
                                content: const Text("Are you sure you want to delete this transaction?"),
                                actions: <Widget>[
                                  TextButton(
                                    onPressed: () => Navigator.of(context).pop(false),
                                    child: const Text("Cancel"),
                                  ),
                                  TextButton(
                                    onPressed: () => Navigator.of(context).pop(true),
                                    child: const Text("Delete", style: TextStyle(color: Colors.red)),
                                  ),
                                ],
                              );
                            },
                          );
                        },
                        onDismissed: (direction) {
                          ref.read(transactionRepositoryProvider).deleteTransaction(t.transaction.uuid);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('${t.category?.name ?? 'Transaction'} deleted')),
                          );
                        },
                        background: Container(
                          color: Colors.red,
                          alignment: Alignment.centerRight,
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: const Icon(Icons.delete, color: Colors.white),
                        ),
                        child: Card(
                          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundColor: color.withAlpha(50),
                              child: Icon(icon, color: color),
                            ),
                            title: Text(
                              t.category?.name ?? 'Uncategorized',
                              style: const TextStyle(fontWeight: FontWeight.bold),
                            ),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '${t.account?.name ?? 'Unknown Account'}'
                                  '${t.transaction.description != null ? ' - ${t.transaction.description}' : ''}',
                                ),
                                if (t.transaction.payee != null)
                                  Text('To: ${t.transaction.payee}', style: const TextStyle(fontSize: 12, color: Colors.grey)),
                              ],
                            ),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                // Display Status if not 'success'
                                if (t.transaction.status != 'success')
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                    decoration: BoxDecoration(
                                      color: t.transaction.status == 'pending' ? Colors.orange : Colors.grey,
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: Text(
                                      t.transaction.status.toUpperCase(),
                                      style: const TextStyle(color: Colors.white, fontSize: 10),
                                    ),
                                  ),
                                const SizedBox(width: 8), // Spacing
                                Text(
                                  '${isExpense ? '-' : '+'}${ref.watch(currencySymbolProvider)}${t.transaction.amount.toStringAsFixed(2)}',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                    color: color,
                                  ),
                                ),
                                IconButton(
                                  icon: const Icon(Icons.delete, color: Colors.grey),
                                  onPressed: () {
                                    showDialog(
                                      context: context,
                                      builder: (BuildContext context) {
                                        return AlertDialog(
                                          title: const Text("Confirm"),
                                          content: const Text("Are you sure you want to delete this transaction?"),
                                          actions: <Widget>[
                                            TextButton(
                                              onPressed: () => Navigator.of(context).pop(),
                                              child: const Text("Cancel"),
                                            ),
                                            TextButton(
                                              onPressed: () {
                                                ref.read(transactionRepositoryProvider).deleteTransaction(t.transaction.uuid);
                                                Navigator.of(context).pop();
                                              },
                                              child: const Text("Delete", style: TextStyle(color: Colors.red)),
                                            ),
                                          ],
                                        );
                                      },
                                    );
                                  },
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}