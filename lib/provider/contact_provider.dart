import 'package:amits_contact/db/db_helper.dart';
import 'package:amits_contact/models/contact_model.dart';
import 'package:flutter/foundation.dart';

class ContactProvider with ChangeNotifier {
  List<ContactModel> _contactList = [];
  List<ContactModel> get contactList => _contactList;

  Future<int> insetContact(ContactModel contactModel) => DBHelper.insertContact(contactModel);

  Future<int> updateEditContact(int id, ContactModel contactModel) {
    return DBHelper.updateContact(id,contactModel);
  }

  void getAllContacts() async{
    _contactList = await DBHelper.getAllContact();
    notifyListeners();
  }

  Future<ContactModel> getContactById(int id) => DBHelper.getContactById(id);

  void updateContact(ContactModel model){
    _contactList.add(model);
    notifyListeners();
  }

  void removedItemFromList(ContactModel model){
    _contactList.remove(model);
    notifyListeners();
  }

  void deleteItemFromList(ContactModel model){
    final contact = _contactList.firstWhere((element) => element.id == model.id);
    final index = _contactList.indexOf(contact);
    _contactList.removeAt(index);
    notifyListeners();
  }

  Future<int> deleteContact(int id){
    return DBHelper.deleteContactById(id);
  }

  Future<int> updateContactFavoriteById(int id, int value){
    return DBHelper.updateContactFavoriteById(id, value);
  }

}