import 'dart:io';

import 'package:amits_contact/models/contact_model.dart';
import 'package:amits_contact/pages/contact_list_page.dart';
import 'package:amits_contact/pages/edit_contact_page.dart';
import 'package:amits_contact/provider/contact_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher_string.dart';
import '../uilts/text_style.dart';

class ContactDetailsPage extends StatefulWidget {
  static const String routeName = '/details';

  @override
  State<ContactDetailsPage> createState() => _ContactDetailsPageState();
}

class _ContactDetailsPageState extends State<ContactDetailsPage> {
  late ContactProvider _provider;
  late ContactModel contact;

  @override
  Widget build(BuildContext context) {
    _provider = Provider.of<ContactProvider>(context, listen: false);
    final argList = ModalRoute.of(context)!.settings.arguments as List;
    final id = argList[0];
    final name = argList[1];

    return Scaffold(
      appBar: AppBar(title: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          TextButton(
              onPressed: ()=> Navigator.pushNamed(context, EditContactPage.routeName,
                  arguments: [contact.id, contact.name],),
              child: Text('EDIT', style: contactDetailAppbar,),
          ),
          TextButton(
              onPressed: () {
                showConfirmationDialog(id);
              },
              child: Text('DELETE', style: contactDetailAppbar,),
          ),
        ],
      ),
        leading: IconButton(
          onPressed: () {
            _provider.getAllContacts();
            Navigator.pop(context, ContactListPage.routeName);
            //Navigator.popAndPushNamed(context, ContactListPage.routeName);
          },
          icon: const Icon(Icons.arrow_back),
        ),
      ),
      body: Consumer<ContactProvider>(
          builder: (context, provider, _) => FutureBuilder<ContactModel>(
              future: provider.getContactById(id),
              builder: (context, snapshot) {
                if(snapshot.hasData){
                  contact = snapshot.data!;
                  return ListView(
                    padding: EdgeInsets.all(5),
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(5.0),
                        child: Card(
                          elevation: 5.0,
                          child: ((contact.image) == '') ?
                          Image.asset('images/placeholder.jpg', width: double.infinity, height: 230, fit: BoxFit.contain,) :
                          Image.file(File(contact.image),width: double.infinity, height: 230, fit: BoxFit.contain,),
                          //Image.network(contact.image, width: double.infinity, height: 250, fit: BoxFit.cover,),
                        ),
                      ),
                      Card(
                          elevation: 1,
                          margin: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(3.0),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(contact.name, textScaler: TextScaler.linear(2),textAlign: TextAlign.center,style: contactDetailName,),
                            ],
                          )
                      ),
                      if (contact.nickname.isNotEmpty) ListTile(
                        title: Text(contact.nickname),
                        leading: Icon(Icons.face_6),
                      ),
                      ListTile(
                        leading: Icon(Icons.phone_android),
                        onTap: () => _callContact(contact.mobile),
                        title: Text(contact.mobile),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(onPressed: () {
                              _callContact(contact.mobile);
                            }, icon: Icon(Icons.call)),
                            IconButton(onPressed: () {
                              _smsContact(contact.mobile);
                            }, icon: Icon(Icons.sms)),
                          ],
                        ),
                      ),
                      //(if condition)?(do if true):(do if false);
                      if (contact.email.isNotEmpty) ListTile(
                        leading: Icon(Icons.markunread_mailbox_outlined),
                        title: Text(contact.email),
                        trailing: IconButton(onPressed: () {
                          _mailContact(contact.email);
                        }, icon: Icon(Icons.email)),
                      ),
                      if (contact.address.isNotEmpty) ListTile(
                        leading: Icon(Icons.maps_home_work_outlined),
                        title: Text(contact.address),
                        trailing: IconButton(onPressed: () {
                          _addressContact(contact.address);
                        }, icon: Icon(Icons.map)),
                      ),
                      if (contact.company.isNotEmpty) ListTile(
                        title: Text(contact.company),
                        leading: Icon(Icons.factory_outlined),
                      ),
                      if (contact.website.isNotEmpty) ListTile(
                        leading: Icon(Icons.web_asset_outlined),
                        title: Text(contact.website),
                        trailing: IconButton(onPressed: () {
                          _webContact(contact.website);
                        }, icon: Icon(Icons.web)),
                      ),
                      if (contact.note.isNotEmpty) ListTile(
                        title: Text(contact.note),
                        leading: Icon(Icons.note_add),
                      ),
                    ],
                  );
                }
                if(snapshot.hasError){
                  return Text('Failed to fetch data');
                }

                return const CircularProgressIndicator();
              }
          )
      ),
    );
  }

  void showConfirmationDialog(int id,) {
    showDialog(
        context: context,
        builder: (context) =>AlertDialog(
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
                _provider.deleteContact(contact.id).then((value){
                  Navigator.popUntil(context, ModalRoute.withName(ContactListPage.routeName));
                  _provider.deleteItemFromList(contact);
                });
              },
              style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.white,
                  backgroundColor: Colors.red
              ),
              child: Text('YES'),
            )
          ],
        ));
  }

  void _callContact(String mobile) async{
    final uri = 'tel:$mobile';
    if(await canLaunchUrlString(uri)) {
      await launchUrlString(uri);
    } else {
      if(mounted){
        ScaffoldMessenger
            .of(context)
            .showSnackBar(
            SnackBar(content: Text('could not launch application'))
        );
      }
      throw 'could not launch application';
    }
  }

  void _smsContact(String mobile) async {
    final uri = 'sms:$mobile';
    if(await canLaunchUrlString(uri)) {
      await launchUrlString(uri);
    } else {
      if(mounted){
        ScaffoldMessenger
            .of(context)
            .showSnackBar(
            SnackBar(content: Text('could not launch application'))
        );
      }
      throw 'could not launch application';
    }
  }

  void _mailContact(String email) async{
    final subject = 'Test';
    final body = 'This is test';
    final uri = 'mailto:$email?subject=$subject&body=$body';
    if(await canLaunchUrlString(uri)) {
      await launchUrlString(uri);
    } else {
      if(mounted){
        ScaffoldMessenger
            .of(context)
            .showSnackBar(
            SnackBar(content: Text('could not launch application'))
        );
      }
      throw 'could not launch application';
    }
  }

  void _webContact(String website) async{
    final uri = 'https://$website';
    if(await canLaunchUrlString(uri)) {
      await launchUrlString(uri);
    } else {
      if(mounted){
        ScaffoldMessenger
            .of(context)
            .showSnackBar(
            SnackBar(content: Text('could not launch application'))
        );
      }
      throw 'could not launch application';
    }
  }

  void _addressContact(String address) async{
    if(Platform.isAndroid){
      final uri = 'geo:0,0?q=$address';
      if(await canLaunchUrlString(uri)) {
        await launchUrlString(uri);
      } else {
          ScaffoldMessenger
              .of(context)
              .showSnackBar(
              SnackBar(content: Text('could not launch application'))
          );

        throw 'could not launch application';
      }
    }else if(Platform.isIOS){
      final uri = 'http://maps.apple.com/?address=$address';
      if(await canLaunchUrlString(uri)) {
        await launchUrlString(uri);
      } else {
          ScaffoldMessenger
              .of(context)
              .showSnackBar(
              SnackBar(content: Text('could not launch application'))
          );
        throw 'could not launch application';
      }
    }

  }

}