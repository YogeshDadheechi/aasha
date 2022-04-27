
import 'dart:io';

import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

import 'Model.dart';

class DatabaseHandler{


  Future<Database> initializedb()async{

    String path = await getDatabasesPath();

    return openDatabase(
        join(path,'mysqldb1.db'),
        onCreate:(database,version)async{
          await database.execute(
            "CREATE TABLE commitem(id INTEGER, name TEXT, range1 TEXT, range2 TEXT, range3 TEXT, optcode TEXT)",
          );
        },
        version: 1
    );

  }

  Future<int> insertUser(List<productdb> users) async {
    int result = 0;
    final Database db = await initializedb();
    for(var user in users){
      result = await db.insert('commitem', user.toMap());
    }
    return result;
  }

  Future<List<productdb>> retrieveUsers() async {
    final Database db = await initializedb();
    final List<Map<String, Object>> queryResult = await db.query('commitem');
    return queryResult.map((e) => productdb.fromMap(e)).toList();
  }

  Future<void> deleteUser(int id) async {
    final db = await initializedb();
    await db.delete(
      'commitem',
      where: "id = ?",
      whereArgs: [id],
    );
  }

  Future<int> update(productdb users) async {
    int result = 0;
    final db = await initializedb();
    result = await db.update(
      'commitem',
      users.toMap(),
      where: "id = ?",
      whereArgs: [users.id],
    );

    return result;
  }


}