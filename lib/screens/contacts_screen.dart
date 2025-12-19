import 'package:flutter/material.dart';
import '../models/contact.dart';
import 'add_edit_contact_screen.dart';
import 'contact_details_screen.dart';

class ContactsScreen extends StatefulWidget {
  const ContactsScreen({super.key});

  @override
  State<ContactsScreen> createState() => _ContactsScreenState();
}

class _ContactsScreenState extends State<ContactsScreen> {
  List<Contact> contacts = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Contacts'),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.teal,
        child: const Icon(Icons.add),
        onPressed: () async {
          Contact? newContact = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const AddEditContactScreen(),
            ),
          );
          if (newContact != null) {
            setState(() {
              contacts.add(newContact);
            });
          }
        },
      ),
      body: contacts.isEmpty
          ? const Center(
              child: Text(
                'No Contacts Added',
                style: TextStyle(color: Colors.grey),
              ),
            )
          : ListView.builder(
              itemCount: contacts.length,
              itemBuilder: (context, index) {
                return Card(
                  elevation: 5,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  margin:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ContactDetailsScreen(
                            contact: contacts[index],
                            heroTag: index,
                          ),
                        ),
                      );
                    },
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(14),
                      leading: Hero(
                        tag: index,
                        child: CircleAvatar(
                          radius: 28,
                          backgroundColor: Colors.teal,
                          child: Text(
                            contacts[index].name[0].toUpperCase(),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      title: Text(
                        contacts[index].name,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      subtitle: Text(contacts[index].phone),
                      trailing: Wrap(
                        spacing: 8,
                        children: [
                          IconButton(
                            icon:
                                const Icon(Icons.edit, color: Colors.blue),
                            onPressed: () async {
                              Contact? edited = await Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => AddEditContactScreen(
                                    contact: contacts[index],
                                    heroTag: index,
                                  ),
                                ),
                              );
                              if (edited != null) {
                                setState(() {
                                  contacts[index] = edited;
                                });
                              }
                            },
                          ),
                          IconButton(
                            icon:
                                const Icon(Icons.delete, color: Colors.red),
                            onPressed: () {
                              setState(() {
                                showDeleteDialog(index);
                              });
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
  void showDeleteDialog(int index) {
  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: const Text('Delete Contact'),
        content: const Text(
          'Are you sure you want to delete this contact?',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context); // close dialog
            },
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
            ),
            onPressed: () {
              setState(() {
                contacts.removeAt(index);
              });
              Navigator.pop(context); // close dialog
            },
            child: const Text('Delete'),
          ),
        ],
      );
    },
  );
}

}
