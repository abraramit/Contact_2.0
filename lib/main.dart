import 'package:amits_contact/pages/contact_details_page.dart';
import 'package:amits_contact/pages/contact_list_page.dart';
import 'package:amits_contact/pages/edit_contact_page.dart';
import 'package:amits_contact/pages/new_contact_page.dart';
import 'package:amits_contact/provider/contact_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(ChangeNotifierProvider(
      create: (context) => ContactProvider()..getAllContacts(),
      child: MyApp()));
}

class MyApp extends StatelessWidget {
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      initialRoute: ContactListPage.routeName,
      routes: {
        ContactListPage.routeName: (context) => ContactListPage(),
        ContactDetailsPage.routeName: (context) => ContactDetailsPage(),
        NewContactPage.routeName: (context) => NewContactPage(),
        EditContactPage.routeName: (context) => EditContactPage(),
      },
    );
  }
}
