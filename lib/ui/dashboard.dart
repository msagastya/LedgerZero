import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:ledger_zero/pages/add_transaction_page.dart';
import 'package:ledger_zero/pages/all_transactions_page.dart';
import 'package:ledger_zero/pages/management_page.dart';
import 'package:ledger_zero/pages/settings_page.dart';
import 'package:ledger_zero/pages/payment_page.dart';
import 'package:ledger_zero/providers.dart';
import 'package:ledger_zero/providers/dashboard_provider.dart';
import 'package:ledger_zero/utils/constants.dart';


import 'package:ledger_zero/data/local_db.dart';

class DashboardScreen extends ConsumerStatefulWidget {
  const DashboardScreen({super.key});

  @override
  ConsumerState<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends ConsumerState<DashboardScreen> {
  int _touchedIndex = -1;
  bool _isBalanceVisible = false;

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  void _showAddOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return SafeArea(
          child: Wrap(
            children: <Widget>[
              ListTile(
                leading: const Icon(Icons.edit),
                title: const Text('Manual Add'),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const AddTransactionPage()),
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.sms),
                title: const Text('Scan SMS'),
                onTap: () async {
                  Navigator.pop(context);
                  await _scanSms(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _scanSms(BuildContext context) async {
    final secureStorage = ref.read(secureStorageServiceProvider);
    final isEnabled = (await secureStorage.readSecureData(AppConstants.smsReadingEnabledKey)) == 'true';

    if (!isEnabled) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please enable Auto-read Bank SMS in Settings first.')),
        );
      }
      return;
    }

    final smsService = ref.read(smsServiceProvider);
    final db = ref.read(databaseProvider);
    final enabledBanks = await (db.select(db.bankEntities)..where((tbl) => tbl.isEnabled.equals(true))).get();
    final bankNames = enabledBanks.map((e) => e.name).toSet();

    final results = await smsService.scanMessages(selectedBanks: bankNames, database: db);
    
    if (mounted) {
      if (results.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('No new transactions found from enabled banks.')),
        );
      } else {
        showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          builder: (context) => DraggableScrollableSheet(
            expand: false,
            initialChildSize: 0.6,
            minChildSize: 0.4,
            maxChildSize: 0.9,
            builder: (context, scrollController) => Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Found ${results.length} Transactions', style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 16),
                  Expanded(
                    child: ListView.builder(
                      controller: scrollController,
                      itemCount: results.length,
                      itemBuilder: (context, index) {
                        final t = results[index];
                        return Card(
                          child: ListTile(
                            title: Text('${t['bankName']}'),
                            subtitle: Text('${t['type']} - ${t['amount']}'),
                            trailing: IconButton(
                              icon: const Icon(Icons.add),
                              onPressed: () {
                                Navigator.of(context).pop();
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => AddTransactionPage(initialData: t),
                                  ),
                                );
                              },
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final dashboardDataAsync = ref.watch(dashboardDataProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Ledger Zero'),
        actions: [
          IconButton(
            icon: const Icon(Icons.grid_view_rounded),
            tooltip: 'Manage',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const ManagementPage()),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            tooltip: 'Settings',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => SettingsPage()),
              );
            },
          ),
        ],
      ),
      body: dashboardDataAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text('Error: $err')),
        data: (dashboardData) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildPendingBanner(context),
                _buildStatsGrid(dashboardData.summary),
                const SizedBox(height: 24),
                const Text('Spending Overview', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 16),
                _buildSpendingChart(context, dashboardData.spendingByCategory),
                const SizedBox(height: 24),
                _buildBudgetStatus(context, dashboardData.spendingByCategory),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Recent Transactions', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(builder: (_) => const AllTransactionsPage()),
                        );
                      },
                      child: const Text('View All'),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                _buildRecentTransactions(context, dashboardData.recentTransactions),
              ],
            ),
          );
        },
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton.extended(
            heroTag: 'pay',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const PaymentPage()),
              );
            },
            icon: const Icon(Icons.payment),
            label: const Text('Pay'),
          ),
          const SizedBox(width: 16),
          FloatingActionButton(
            heroTag: 'add',
            onPressed: () => _showAddOptions(context),
            child: const Icon(Icons.add),
          ),
        ],
      ),
    );
  }

  Widget _buildPendingBanner(BuildContext context) {
    final pendingStream = ref.watch(transactionRepositoryProvider).watchPendingTransactions();
    return StreamBuilder<List<TransactionWithDetails>>(
      stream: pendingStream,
      builder: (context, snapshot) {
        if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const SizedBox.shrink();
        }
        final pending = snapshot.data!;
        return Card(
          color: Colors.orange.shade100,
          margin: const EdgeInsets.only(bottom: 16),
          child: ListTile(
            leading: const Icon(Icons.pending_actions, color: Colors.orange),
            title: Text('${pending.length} Pending Transactions', style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: const Text('Payments waiting for confirmation'),
            trailing: ElevatedButton(
              onPressed: () => _showPendingDialog(context, pending),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.orange, foregroundColor: Colors.white),
              child: const Text('Review'),
            ),
          ),
        );
      },
    );
  }

  void _showPendingDialog(BuildContext context, List<TransactionWithDetails> pending) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Pending Transactions'),
        content: SizedBox(
          width: double.maxFinite,
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: pending.length,
            itemBuilder: (context, index) {
              final t = pending[index];
              return ListTile(
                title: Text('${t.transaction.description}'),
                subtitle: Text('${ref.watch(currencySymbolProvider)}${t.transaction.amount}'),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.check, color: Colors.green),
                      onPressed: () async {
                        if (pending.length == 1 && mounted) {
                          Navigator.pop(context);
                        }
                      },
                    ),
                    IconButton(
                      icon: const Icon(Icons.close, color: Colors.red),
                      onPressed: () async {
                        await ref.read(transactionRepositoryProvider).deleteTransaction(t.transaction.uuid);
                        if (pending.length == 1 && mounted) {
                          Navigator.pop(context);
                        }
                      },
                    ),
                  ],
                ),
              );
            },
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Close')),
        ],
      ),
    );
  }

  Widget _buildBudgetStatus(BuildContext context, List<Map<String, Object?>> spending) {
    final categoriesAsync = ref.watch(categoriesStreamProvider);
    return categoriesAsync.when(
      loading: () => const SizedBox.shrink(),
      error: (e, s) => const SizedBox.shrink(),
      data: (categories) {
        final budgetedCategories = categories.where((c) => c.budgetLimit != null && c.budgetLimit! > 0).toList();
        if (budgetedCategories.isEmpty) return const SizedBox.shrink();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Budget Status', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            ...budgetedCategories.map((category) {
              final spentMap = spending.firstWhere(
                (s) => s['name'] == category.name, 
                orElse: () => {'total': 0.0},
              );
              final spent = (spentMap['total'] as num).toDouble();
              final limit = category.budgetLimit!;
              final progress = (spent / limit).clamp(0.0, 1.0);
              final isOverBudget = spent > limit;

              return Padding(
                padding: const EdgeInsets.only(bottom: 12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(category.name, style: const TextStyle(fontWeight: FontWeight.w500)),
                        Text(
                          '${ref.watch(currencySymbolProvider)}${spent.toStringAsFixed(0)} / ${limit.toStringAsFixed(0)}',
                          style: TextStyle(
                            color: isOverBudget ? Colors.red : Colors.grey[700],
                            fontWeight: isOverBudget ? FontWeight.bold : FontWeight.normal,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    LinearProgressIndicator(
                      value: progress,
                      color: isOverBudget ? Colors.red : Colors.green,
                      backgroundColor: Colors.grey[200],
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ],
                ),
              );
            }),
          ],
        );
      },
    );
  }

  Widget _buildStatsGrid(TransactionSummary summary) {
    final List<Widget> stats = [
      _statCard('Income', '${ref.watch(currencySymbolProvider)}${summary.totalIncome.toStringAsFixed(2)}',
          Colors.green, Icons.arrow_upward, false),
      _statCard('Expense', '${ref.watch(currencySymbolProvider)}${summary.totalExpenses.toStringAsFixed(2)}',
          Colors.red, Icons.arrow_downward, false),
      _statCard(
          'Balance',
          '${ref.watch(currencySymbolProvider)}${summary.netBalance.toStringAsFixed(2)}',
          Colors.indigo,
          Icons.account_balance_wallet,
          true),
      _statCard('Transactions', '${summary.transactionCount}',
          Colors.orange, Icons.receipt_long, false),
    ];

    return AnimationLimiter(
      child: GridView.count(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 1.8,
        children: List.generate(
          stats.length,
          (index) => AnimationConfiguration.staggeredGrid(
            position: index,
            duration: const Duration(milliseconds: 375),
            columnCount: 2,
            child: SlideAnimation(
              verticalOffset: 50.0,
              child: FadeInAnimation(
                child: stats[index],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _statCard(String title, String value, Color color, IconData icon, bool isBalance) {
    return GestureDetector(
      onTap: isBalance ? () => setState(() => _isBalanceVisible = !_isBalanceVisible) : null,
      child: Container(
        decoration: BoxDecoration(
          color: color.withAlpha(AppConstants.colorAlpha10Percent),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withAlpha(AppConstants.colorAlpha30Percent)),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(title,
                      style: TextStyle(fontSize: 16, color: Colors.grey[700])),
                  Icon(icon, size: 24, color: color),
                ],
              ),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  isBalance && !_isBalanceVisible ? '****' : value,
                    style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: color)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSpendingChart(
      BuildContext context, List<Map<String, Object?>> data) {
    if (data.isEmpty) {
      return SizedBox(
        height: 250,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Icon(Icons.pie_chart_outline, size: 64, color: Colors.grey),
              SizedBox(height: 16),
              Text('Add an expense to see the spending chart.'),
            ],
          ),
        ),
      );
    }

    final totalSpending = data.isNotEmpty ? data.map((e) => e['total'] as num).reduce((a, b) => a + b) : 1;

    return Column(
      children: [
        SizedBox(
          height: 250,
          child: PieChart(
            PieChartData(
              pieTouchData: PieTouchData(
                touchCallback: (FlTouchEvent event, pieTouchResponse) {
                  setState(() {
                    if (!event.isInterestedForInteractions ||
                        pieTouchResponse == null ||
                        pieTouchResponse.touchedSection == null) {
                      _touchedIndex = -1;
                      return;
                    }
                    _touchedIndex =
                        pieTouchResponse.touchedSection!.touchedSectionIndex;
                  });
                },
              ),
              borderData: FlBorderData(show: false),
              sectionsSpace: 2,
              centerSpaceRadius: 40,
              sections: List.generate(data.length, (i) {
                final isTouched = i == _touchedIndex;
                final fontSize = isTouched ? 20.0 : 14.0;
                final radius = isTouched ? 70.0 : 60.0;
                final color = Colors.primaries[i % Colors.primaries.length];
                final item = data[i];
                final amount = (item['total'] as num).toDouble();
                final percentage =
                    (amount / (totalSpending == 0 ? 1 : totalSpending) * 100).toStringAsFixed(1);

                return PieChartSectionData(
                  color: color,
                  value: amount,
                  title: '$percentage%',
                  radius: radius,
                  titleStyle: TextStyle(
                    fontSize: fontSize,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    shadows: const [Shadow(color: Colors.black, blurRadius: 2)],
                  ),
                );
              }),
            ),
          ),
        ),
        const SizedBox(height: 18),
        Wrap(
          spacing: 16,
          runSpacing: 8,
          alignment: WrapAlignment.center,
          children: List.generate(data.length, (i) {
            final item = data[i];
            final color = Colors.primaries[i % Colors.primaries.length];
            return _indicator(
              color: color,
              text: item['name'] as String,
              isSquare: true,
            );
          }),
        ),
      ],
    );
  }

  Widget _indicator({
    required Color color,
    required String text,
    required bool isSquare,
    double size = 16,
    Color textColor = const Color(0xff505050),
  }) =>
      Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              shape: isSquare ? BoxShape.rectangle : BoxShape.circle,
              color: color,
            ),
          ),
          const SizedBox(width: 4),
          Text(
            text,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: textColor,
            ),
          )
        ],
      );

  Widget _buildRecentTransactions(
      BuildContext context, List<TransactionWithDetails> transactions) {
    if (transactions.isEmpty) {
      return Center(
        child: Column(
          children: const [
            Icon(Icons.receipt_long_outlined, size: 64, color: Colors.grey),
            SizedBox(height: 16),
            Text('No transactions yet', style: TextStyle(color: Colors.grey)),
            SizedBox(height: 8),
            Text('Tap "+" to add your first transaction'),
          ],
        ),
      );
    }
    return AnimationLimiter(
      child: ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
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
                    color: Theme.of(context).colorScheme.surfaceContainerHighest.withAlpha(100),
                    margin: const EdgeInsets.symmetric(vertical: 4.0),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: color.withAlpha(AppConstants.colorAlpha10Percent),
                        child: Icon(icon, color: color),
                      ),
                      title: Text(
                        t.category?.name ?? 'Uncategorized',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text(
                        '${t.account?.name ?? 'Unknown Account'}'
                        '${t.transaction.description != null ? ' - ${t.transaction.description}' : ''}',
                      ),
                      trailing: Text(
                        '${isExpense ? '-' : '+'}${ref.watch(currencySymbolProvider)}${t.transaction.amount.toStringAsFixed(2)}',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: color,
                        ),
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
  }
}
