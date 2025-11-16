import 'dart:io';

import 'package:amits_contact/pages/contact_details_page.dart';
import 'package:amits_contact/pages/new_contact_page.dart';
import 'package:amits_contact/provider/contact_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ContactListPage extends StatefulWidget {
  static const String routeName = '/';

  @override
  State<ContactListPage> createState() => _ContactListPageState();
}

class _ContactListPageState extends State<ContactListPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Contacts'),
      ),
      body: Consumer<ContactProvider>(
          builder: (context, provider, _) => ListView.builder(
              itemCount: provider.contactList.length,
              itemBuilder: (context, index) {
                final contact = provider.contactList[index];
                return Dismissible(
                  key: UniqueKey(),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    padding: const EdgeInsets.only(right: 20),
                    color: Colors.red,
                    alignment: Alignment.centerRight,
                    child: const Icon(
                      Icons.delete,
                      color: Colors.white,
                      size: 40,
                    ),
                  ),
                  confirmDismiss: showConfirmationDialog,
                  onDismissed: (_) {
                    provider.deleteContact(contact.id).then((value) {
                      provider.removedItemFromList(contact);
                    });
                  },
                  child: Card(
                    elevation: 3,
                    child: ListTile(
                      onTap: () {
                        Navigator.pushNamed(context, ContactDetailsPage.routeName,
                          arguments: [contact.id, contact.name],
                        );
                      },
                      contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 4),
                      leading: Card(
                        elevation: 2.0,
                        child: ((contact.image) == '')
                            ? Image.asset('images/placeholder.jpg',)
                            : Image.file(File(contact.image),),
                      ),
                      title: Text(contact.name),
                      subtitle: Text(contact.mobile),
                      trailing: Consumer<ContactProvider>(
                        builder: (context, provider, _) => IconButton(
                          icon: Icon(contact.favorite ? Icons.favorite : Icons.favorite_border),
                          onPressed: () {
                            final value = contact.favorite ? 0 : 1;
                            provider
                                .updateContactFavoriteById(contact.id, value)
                                .then((value) {
                              setState(() {
                                contact.favorite = !contact.favorite;
                              });
                            });
                          },
                        ),
                      ),
                    ),
                  ),
                );
              })),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () => Navigator.pushNamed(context, NewContactPage.routeName),
      ),
    );
  }

  Future<bool?> showConfirmationDialog(DismissDirection direction) {
    return showDialog(
        context: context,
        builder: (context) => AlertDialog(
              title: const Text('Delete Contact !!!'),
              content: const Text('Sure to delete this contact?'),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context, false);
                  },
                  child: Text('CANCEL'),
                ),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context, true);
                  },
                  style: ElevatedButton.styleFrom(
                      foregroundColor: Colors.white,
                      backgroundColor: Colors.red),
                  child: Text('YES'),
                )
              ],
            ));
  }
}
