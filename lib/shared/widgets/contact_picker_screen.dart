import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_contacts/flutter_contacts.dart';
import 'package:ledger_zero/providers.dart'; // Assuming contactServiceProvider is here

class ContactPickerScreen extends ConsumerStatefulWidget {
  const ContactPickerScreen({super.key});

  @override
  ConsumerState<ContactPickerScreen> createState() => _ContactPickerScreenState();
}

class _ContactPickerScreenState extends ConsumerState<ContactPickerScreen> {
  List<Contact> _allContacts = [];
  List<Contact> _filteredContacts = [];
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _fetchContacts();
    _searchController.addListener(_filterContacts);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _fetchContacts() async {
    final contactService = ref.read(contactServiceProvider);
    if (await contactService.requestContactPermission()) {
      _allContacts = await contactService.getContacts();
      _filteredContacts = _allContacts;
      setState(() {});
    } else {
      // Handle permission denied
      if (!mounted) return; // Add mounted check
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Contact permission denied. Cannot fetch contacts.')),
      );
      if (mounted) Navigator.of(context).pop(); // Go back if permission denied
    }
  }

  void _filterContacts() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      _filteredContacts = _allContacts
          .where((contact) =>
              contact.displayName.toLowerCase().contains(query) ||
              contact.phones.any((phone) => phone.number.toLowerCase().contains(query)))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Select Contact'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: _searchController,
              decoration: const InputDecoration(
                labelText: 'Search Contacts',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
            ),
          ),
          Expanded(
            child: _filteredContacts.isEmpty && _searchController.text.isNotEmpty
                ? const Center(child: Text('No matching contacts found.'))
                : _filteredContacts.isEmpty && _allContacts.isEmpty
                    ? const Center(child: CircularProgressIndicator()) // Loading or permission denied
                    : ListView.builder(
                        itemCount: _filteredContacts.length,
                        itemBuilder: (context, index) {
                          final contact = _filteredContacts[index];
                          return ListTile(
                            leading: CircleAvatar(
                              child: Text(contact.displayName.isNotEmpty
                                  ? contact.displayName[0].toUpperCase()
                                  : ''),
                            ),
                            title: Text(contact.displayName),
                            subtitle: Text(contact.phones.isNotEmpty
                                ? contact.phones.first.number
                                : 'No phone'),
                            onTap: () {
                              Navigator.of(context).pop(contact); // Return selected contact
                            },
                          );
                        },
                      ),
          ),
        ],
      ),
    );
  }
}