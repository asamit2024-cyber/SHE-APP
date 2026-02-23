import 'package:flutter/material.dart';

import '../models/trusted_contact.dart';
import '../services/app_controller.dart';

class TrustedContactsScreen extends StatelessWidget {
  const TrustedContactsScreen({super.key, required this.controller});

  final AppController controller;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        return Scaffold(
          appBar: AppBar(title: const Text('Trusted Contacts')),
          floatingActionButton: FloatingActionButton.extended(
            onPressed: () => _showAddContact(context),
            icon: const Icon(Icons.add_rounded),
            label: const Text('Add Contact'),
          ),
          body: Padding(
            padding: const EdgeInsets.all(16),
            child: controller.contacts.isEmpty
                ? const Center(child: Text('No contacts added yet.'))
                : ListView.builder(
                    itemCount: controller.contacts.length,
                    itemBuilder: (context, index) {
                      final c = controller.contacts[index];
                      return Dismissible(
                        key: ValueKey(c.phone),
                        onDismissed: (_) => controller.deleteContact(c),
                        background: Container(
                          alignment: Alignment.centerRight,
                          color: Colors.red,
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: const Icon(Icons.delete, color: Colors.white),
                        ),
                        child: Card(
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                          child: Padding(
                            padding: const EdgeInsets.all(14),
                            child: Column(
                              children: [
                                Row(
                                  children: [
                                    CircleAvatar(
                                      backgroundColor: const Color(0xFFB11226).withOpacity(0.12),
                                      child: Text(c.name.substring(0, 1).toUpperCase()),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(c.name, style: const TextStyle(fontWeight: FontWeight.w700)),
                                          Text(c.phone),
                                        ],
                                      ),
                                    ),
                                    Radio<TrustedContact>(
                                      value: c,
                                      groupValue: controller.primaryContact,
                                      onChanged: (value) {
                                        if (value != null) controller.setPrimaryContact(value);
                                      },
                                    ),
                                  ],
                                ),
                                Row(
                                  children: [
                                    const Text('Auto-SOS'),
                                    const Spacer(),
                                    Switch(
                                      value: c.autoSosEnabled,
                                      onChanged: (value) => controller.toggleContactAutoSos(c, value),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        );
      },
    );
  }

  Future<void> _showAddContact(BuildContext context) async {
    final name = TextEditingController();
    final phone = TextEditingController();

    await showDialog<void>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Add Trusted Contact'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: name, decoration: const InputDecoration(labelText: 'Name')),
              const SizedBox(height: 10),
              TextField(controller: phone, decoration: const InputDecoration(labelText: 'Phone')), 
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
            FilledButton(
              onPressed: () {
                final added = controller.addContact(name.text.trim(), phone.text.trim());
                Navigator.pop(context);
                if (!added) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Maximum 5 contacts allowed.')),
                  );
                }
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }
}
