import 'package:flutter/material.dart';
import 'package:ledger_zero/pages/manage_accounts_page.dart';
import 'package:ledger_zero/pages/manage_categories_page.dart';
import 'package:ledger_zero/pages/manage_investments_page.dart';
import 'package:ledger_zero/pages/manage_liabilities_page.dart';
import 'package:ledger_zero/pages/manage_payment_apps_page.dart';
import 'package:ledger_zero/pages/manage_banks_page.dart'; // Import ManageBanksPage

class ManagementPage extends StatelessWidget {
  const ManagementPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Manage'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildManagementTile(
            context,
            title: 'Accounts',
            subtitle: 'Manage your bank accounts, credit cards, and wallets.',
            icon: Icons.account_balance_wallet,
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const ManageAccountsPage()),
            ),
          ),
          _buildManagementTile(
            context,
            title: 'Banks (SMS)',
            subtitle: 'Configure banks for SMS auto-reading.',
            icon: Icons.sms,
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const ManageBanksPage()),
            ),
          ),
          _buildManagementTile(
            context,
            title: 'Categories',
            subtitle: 'Organize your income and expenses into categories.',
            icon: Icons.category,
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const ManageCategoriesPage()),
            ),
          ),
          _buildManagementTile(
            context,
            title: 'Investments',
            subtitle: 'Track your stocks, mutual funds, and other investments.',
            icon: Icons.trending_up,
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const ManageInvestmentsPage()),
            ),
          ),
          _buildManagementTile(
            context,
            title: 'Liabilities',
            subtitle: 'Manage your loans, EMIs, and other liabilities.',
            icon: Icons.money_off,
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const ManageLiabilitiesPage()),
            ),
          ),
          _buildManagementTile(
            context,
            title: 'Payment Apps',
            subtitle: 'Manage your UPI and other payment apps.',
            icon: Icons.apps,
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const ManagePaymentAppsPage()),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildManagementTile(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16.0),
      child: ListTile(
        leading: Icon(icon, size: 40, color: Theme.of(context).primaryColor),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        onTap: onTap,
      ),
    );
  }
}
