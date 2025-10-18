import 'dart:io';

import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

class Dbhelper {
  Dbhelper._();

  static final Dbhelper getinstance = Dbhelper._();
  static final String recentmealtablename = 'quickmeal';
  static final String recentcolumnsNo = 'S_No';
  static final String recentcolumnmealname = 'Meal_Name';
  static final String recentcolumnmealcalories = 'Meal_Calories';
  static final String recentcolumnmealcarbs = 'Meal_Carbs';
  static final String recentcolummealprotien = 'Meal_Protien';
  static final String recentcolumnmealfats = 'Meal_Fats';
  static final String recentcolumnmealquantity = 'Meal_Quantity';

  Database? myDB;

  Future getdb() async {
    if (myDB != null) {
      return myDB!;
    } else {
      myDB = await opendb();
      return myDB!;
    }
  }

  Future<Database> opendb() async {
    Directory appdir = await getApplicationDocumentsDirectory();
    String dbpath = join(appdir.path, 'recentMeal.db');

    return await openDatabase(
      dbpath,
      onCreate: (db, version) async {
        await db.execute(
          'CREATE TABLE $recentmealtablename ('
          '$recentcolumnsNo INTEGER PRIMARY KEY AUTOINCREMENT, '
          '$recentcolumnmealname TEXT, '
          '$recentcolumnmealcalories INTEGER, '
          '$recentcolumnmealcarbs INTEGER, '
          '$recentcolummealprotien INTEGER, '
          '$recentcolumnmealfats INTEGER, '
          '$recentcolumnmealquantity TEXT)',
        );
      },
      version: 1,
    );
  }

  Future<bool> addrecentmeal({
    required String name,
    required int calorie,
    required int fats,
    required int carbs,
    required int protein,
    required String quantity,
  }) async {
    var db = await getdb();

    int roweffected = await db.insert(recentmealtablename, {
      recentcolumnmealname: name,
      recentcolumnmealfats: fats,
      recentcolummealprotien: protein,
      recentcolumnmealcalories: calorie,
      recentcolumnmealcarbs: carbs,
      recentcolumnmealquantity: quantity,
    });

    List<Map<String, dynamic>> allMeals = await db.query(
      recentmealtablename,
      orderBy: '$recentcolumnsNo DESC',
    );

    if (allMeals.length > 5) {
      int oldestId = allMeals.last[recentcolumnsNo] as int;
      await db.delete(
        recentmealtablename,
        where: '$recentcolumnsNo = ?',
        whereArgs: [oldestId],
      );
    }
    return roweffected > 0;
  }

  Future<List<Map<String, dynamic>>> fetchrecentmeal() async {
    var db = await getdb();

    List<Map<String, dynamic>> recentmealdata = await db.query(
      recentmealtablename,
    );
    return recentmealdata;
  }
}
