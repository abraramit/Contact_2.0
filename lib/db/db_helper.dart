import 'package:amits_contact/models/contact_model.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart' as path;

class DBHelper{
  static final String _createTableContact = '''create table $tableContact(
  $tableContactColId integer primary key autoincrement,
  $tableContactColName text,
  $tableContactColMobile text,
  $tableContactColEmail text,
  $tableContactColAddress text,
  $tableContactColCompany text,
  $tableContactColWebsite text,
  $tableContactColNickname text,
  $tableContactColNote text,
  $tableContactColFavorite integer,
  $tableContactColImage text)''';
  static Future<Database> open() async {
    final rootPath = await getDatabasesPath();
    final dbpath = path.join(rootPath, 'contact_db');
    return openDatabase(dbpath, version: 2, onCreate: (db,version) async{
      await db.execute(_createTableContact);
    }, onUpgrade: (db, oldVersion, newVersion) async{
      if(oldVersion == 1) {
        db.execute('alter table $tableContact add column $tableContactColFavorite integer not null default 0');
      }
    });
  }

  static Future<int> insertContact(ContactModel contactModel) async {
    final db = await open();
    return db.insert(tableContact, contactModel.toMap());
  }

  static Future<int> updateContact(int id,ContactModel contactModel) async{
    final db = await open();
    return db.update(tableContact,
      contactModel.toMap(),
      where: '$tableContactColId = ?', whereArgs: [id],);
  }

  static Future<List<ContactModel>> getAllContact() async {
    final db = await open();
    final List<Map<String, dynamic>> mapList = await db.query(tableContact);
    return List.generate(mapList.length, (index) => ContactModel.fromMap(mapList[index]));
  }

  static Future<ContactModel> getContactById(int id) async {
    final db = await open();
    final List<Map<String, dynamic>> mapList = await db.query(tableContact, where: '$tableContactColId = ?',whereArgs: [id]);
    return ContactModel.fromMap(mapList.first);
  }

  static Future<int> deleteContactById(int id) async {
    final db = await open();
    return db.delete(tableContact, where: '$tableContactColId = ?', whereArgs: [id]);
  }

  static Future<int> updateContactFavoriteById(int id, int value) async {
    final db = await open();
    return db.update(tableContact, {tableContactColFavorite : value}, where: '$tableContactColId = ?', whereArgs: [id]);
  }

}