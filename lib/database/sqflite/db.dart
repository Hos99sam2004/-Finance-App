import 'dart:async';

import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class SqlDb {
  /// علشان اعمل init مرة واحد فقط .
  ///  
  static Database? _db;
  Future<Database?> get db async {
    if (_db == null) {
      _db = await intialDb();
      return _db;
    } else {
      return _db;
    }
  }

  intialDb() async {
    // مكان تخزن قاعدة البيانات
    String? databasePath = await getDatabasesPath();
    // String path = (databasePath + "finance.db");
    String path = join(databasePath, 'notes.db');
    Database myDb = await openDatabase(
      path,
      onCreate: _onCreate,
      version: 4,
      onUpgrade: _onUpgrade,
    );
    return myDb;
  }

  FutureOr<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    print("onUpgrade =========================================");
    await db.execute(
      "ALTER TABLE 'notes' ADD COLUMN 'color' TEXT  DEFAULT 'Default red'",
    );
  }

  //  create database  tables
  Future<void> _onCreate(Database db, int version) async {
    Batch batch = db.batch();
    batch.execute('''
  CREATE TABLE "notes" (
     'id' INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
     'title' TEXT NOT NULL DEFAULT 'Default title',
     'note' TEXT NOT NULL
  )
''');
    batch.execute('''
  CREATE TABLE "Student" (
     'id' INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
     'title' TEXT NOT NULL DEFAULT 'Default title',
     'note' TEXT NOT NULL
  )
''');
    await batch.commit();
    print(
      "database created and tables created =========================================",
    );
  }

  readData(String sql) async {
    Database? mydb = await db;
    List<Map> response = await mydb!.rawQuery(sql);
    return response;
  }

  insertData(String sql) async {
    Database? mydb = await db;
    int response = await mydb!.rawInsert(sql);
    return response;
  }

  updateData(String sql) async {
    Database? mydb = await db;
    int response = await mydb!.rawUpdate(sql);
    return response;
  }

  deleteData(String sql) async {
    Database? mydb = await db;
    int response = await mydb!.rawDelete(sql);
    return response;
  }

  DeleteDB() async {
    String? databasePath = await getDatabasesPath();
    String path = join(databasePath, 'notes.db');
    await deleteDatabase(path);
  }

/// select
/// update
/// delete
/// insert


  read(String table) async {
    Database? mydb = await db;
    List<Map> response = await mydb!.query(table);
    return response;
  }

  insert(String table , Map<String,Object> values) async {
    Database? mydb = await db;
    int response = await mydb!.insert(table,values);
    return response;
  }

  update(String table ,Map<String,Object> values,String? mywhere) async {
    Database? mydb = await db;
    int response = await mydb!.update(table,values,where: mywhere);
    return response;
  }

  delete(String table,String? mywhere) async {
    Database? mydb = await db;
    int response = await mydb!.delete(table,where: mywhere);
    return response;
  }






}
