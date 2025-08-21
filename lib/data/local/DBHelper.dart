


import 'dart:io';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';


class DBHelper{

  static final TableNote="notes";
  static final SerialNO ="s_no";
  static final Column_Note_Title="column_note_title";
  static final Column_Note_Discriprion="column_note_discriprion";



  DBHelper._();

  static DBHelper getInstance(){
    return DBHelper._();
  }

  Database? myDB;

  Future<Database> getDB()async{

    if (myDB != null){
      return myDB!;
    }else{
      myDB= await openDB();
      return myDB!;
    }

  }

  //getApplicationDocumentsDirectory
  //getApplicationCacheDirectory



  Future<Database> openDB() async{
    // Directory dirPath =await getApplicationCacheDirectory();
    Directory dirPath = await getApplicationDocumentsDirectory();
    String dbPath=join(dirPath.path,"noteDB.db");

    return await openDatabase(
      dbPath,
      version: 1,
      onCreate: (db, version) async {
        await db.execute(
            "CREATE TABLE $TableNote ("
                "$SerialNO INTEGER PRIMARY KEY AUTOINCREMENT, "
                "$Column_Note_Title TEXT, "
                "$Column_Note_Discriprion TEXT)"
        );
      },
    );
  }

  Future<bool> addNote({
    required String mTitle
    ,required String mDiscription
  }) async{
    var db = await getDB();

    int rowsEffected = await db.insert(TableNote,{
      Column_Note_Title : mTitle,
      Column_Note_Discriprion :mDiscription
    });
    return rowsEffected>0;
  }

  Future<bool> deleteNote({required int id}) async{

    var db =await getDB();

    int rowsAffected = await db.delete(
      TableNote,
      where: "$SerialNO = ?",
      whereArgs: [id],
    );

    return rowsAffected > 0;


}



  Future<List<Map<String, dynamic>>> getAllNots() async {
    var db = await getDB();
    List<Map<String, dynamic>> mData = await db.query(TableNote);
    return mData;
  }



}


