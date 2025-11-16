import 'dart:io';

import 'package:amits_contact/pages/contact_details_page.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import '../models/contact_model.dart';
import '../provider/contact_provider.dart';
import '../uilts/text_style.dart';
import 'contact_list_page.dart';

class EditContactPage extends StatefulWidget {
  static const String routeName = '/edit_contact';

  @override
  State<EditContactPage> createState() => _EditContactPageState();
}

class _EditContactPageState extends State<EditContactPage> {
  final _formKey = GlobalKey<FormState>();

  late ContactProvider _provider;
  late ContactModel contact;
  bool hasSetControllers = false;

  String? _imagePath;
  ImageSource _imageSource = ImageSource.camera;
  String image = '';

  final _nameController =TextEditingController();
  final _mobileController =TextEditingController();
  final _emailController =TextEditingController();
  final _addressController =TextEditingController();
  final _companyController =TextEditingController();
  final _websiteController =TextEditingController();
  final _noteController =TextEditingController();
  final _nicknameController =TextEditingController();


  @override
  void dispose() {
    _nameController.dispose();
    _mobileController.dispose();
    _emailController.dispose();
    _addressController.dispose();
    _companyController.dispose();
    _websiteController.dispose();
    _noteController.dispose();
    _nicknameController.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    _provider = Provider.of<ContactProvider>(context, listen: false);
    final agrList = ModalRoute.of(context)!.settings.arguments as List;
    final id = agrList[0];

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            TextButton(
                onPressed: () => Navigator.pop(context, ContactDetailsPage.routeName),
                child: Text('CANCEL',style: newContactAppbar,),
            ),
            TextButton(
                onPressed: ()=> _saveContact(),
                child: Text('SAVE',style: newContactAppbar,),
            ),
          ],
        ),
      ),
      body: Form(
        key: _formKey,
          child: Consumer<ContactProvider>(
            builder: (context, provider, _) => FutureBuilder<ContactModel>(
              future: provider.getContactById(id),
              builder: (context, snapshot) {
                if (snapshot.hasData) {
                  contact = snapshot.data!;
                  if(!hasSetControllers){
                    _nameController.text = contact.name;
                    _mobileController.text = contact.mobile;
                    _emailController.text = contact.email;
                    _addressController.text = contact.address;
                    _companyController.text = contact.company;
                    _websiteController.text = contact.website;
                    _nicknameController.text = contact.nickname;
                    _noteController.text = contact.note;
                    _imagePath = contact.image;
                    image = contact.image;
                    hasSetControllers = true;
                  }
                  return ListView(
                    padding: EdgeInsets.symmetric(
                        horizontal: 25.0, vertical: 2.0),
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(5.0),
                        child: Card(
                          elevation: 5.0,
                          child: _imagePath == '' ?
                          Image.asset('images/placeholder.jpg', width: double.infinity, height: 230, fit: BoxFit.contain,) :
                          Image.file(File(_imagePath!),width: double.infinity, height: 230, fit: BoxFit.contain,),
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          IconButton(
                            onPressed: () {
                              _imageSource = ImageSource.gallery;
                              _takePhoto();
                            },
                            icon: Icon(Icons.photo_outlined),
                          ),
                          IconButton(
                            onPressed: () {
                              _imageSource = ImageSource.camera;
                              _takePhoto();
                            },
                            icon: Icon(Icons.photo_camera_outlined),
                          ),
                        ],
                      ),
                      TextFormField(
                        controller: _nameController,
                        decoration: InputDecoration(
                          labelText: 'Name',
                          suffixIcon: Icon(Icons.face),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please give a name to identify';
                          }
                          if (value.length > 20) {
                            return 'Name should be less than 20 character';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 7.0,),
                      TextFormField(
                        controller: _mobileController,
                        keyboardType: TextInputType.phone,
                        decoration: InputDecoration(
                            labelText: 'mobile',
                            suffixIcon: Icon(Icons.phone_android)
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'This field must not be empty';
                          }
                          if (value.length > 15) {
                            return 'Name should be less than 15 character';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 7,),
                      TextFormField(
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        decoration: InputDecoration(
                            labelText: 'email',
                            suffixIcon: Icon(Icons.mail_outline)
                        ),
                        validator: (value) {
                          return null;
                        },
                      ),
                      SizedBox(height: 7,),
                      TextFormField(
                        controller: _addressController,
                        keyboardType: TextInputType.streetAddress,
                        decoration: InputDecoration(
                            labelText: 'Address',
                            suffixIcon: Icon(Icons.home_work_outlined)
                        ),
                        validator: (value) {
                          return null;
                        },
                      ),
                      SizedBox(height: 7,),
                      TextFormField(
                        controller: _companyController,
                        keyboardType: TextInputType.name,
                        decoration: InputDecoration(
                            labelText: 'Company',
                            suffixIcon: Icon(Icons.factory_outlined)
                        ),
                        validator: (value) {
                          return null;
                        },
                      ),
                      SizedBox(height: 7,),
                      TextFormField(
                        controller: _websiteController,
                        keyboardType: TextInputType.url,
                        decoration: InputDecoration(
                            labelText: 'website',
                            suffixIcon: Icon(Icons.web)
                        ),
                        validator: (value) {
                          return null;
                        },
                      ),
                      SizedBox(height: 7,),
                      TextFormField(
                        controller: _nicknameController,
                        keyboardType: TextInputType.text,
                        decoration: InputDecoration(
                            labelText: 'Nickname',
                            suffixIcon: Icon(Icons.face_5)
                        ),
                        validator: (value) {
                          return null;
                        },
                      ),
                      SizedBox(height: 7,),
                      TextFormField(
                        controller: _noteController,
                        keyboardType: TextInputType.text,
                        decoration: InputDecoration(
                          labelText: 'Note',
                          suffixIcon: Icon(Icons.sticky_note_2_outlined),
                        ),
                        validator: (value) {
                          return null;
                        },
                      ),
                      SizedBox(height: 50,),
                    ],
                  );
                }
                if(snapshot.hasError){
                  return Text('Failed to fetch data');
                }

                return const CircularProgressIndicator();
              }
            ),
          ),
      ),
    );
  }

  void _takePhoto() async {
    final imageFile = await ImagePicker().pickImage(source: _imageSource, );
    if(imageFile != null){
      setState(() {
        _imagePath = imageFile.path;
      });
      image = _imagePath!;
    }
  }

  void _saveContact() {
    if(_formKey.currentState!.validate()) {
      final contact2 = ContactModel(
        name: _nameController.text,
        mobile: _mobileController.text,
        email: _emailController.text,
        address: _addressController.text,
        company: _companyController.text,
        website: _websiteController.text,
        nickname: _nicknameController.text,
        note: _noteController.text,
        image: image,
      );
      /*_provider.updateEditContact(contact.id,contact2).then((rowId){
        _provider.getAllContacts();
        Navigator.popUntil(context, ModalRoute.withName(ContactListPage.routeName));
      }).catchError((error){
        throw error;
      });*/
      _provider.updateEditContact(contact.id,contact2).then((rowId){
        _provider.getAllContacts();
        Navigator.popAndPushNamed(context, ContactDetailsPage.routeName,
          arguments: [contact.id, contact.name]);
      }).catchError((error){
        throw error;
      });
    }

  }

}
