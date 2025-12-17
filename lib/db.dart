import 'package:mydiary/diary.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static final _databaseName = "mydiary.db";
  static final _databaseVersion = 1;
  static final tablename = 'tbl_mydiary';

  static final DatabaseHelper _instance = DatabaseHelper._internal();

  factory DatabaseHelper() {
    return _instance;
  }

  DatabaseHelper._internal();

  static Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!; // Database already loaded → return it
    _db = await _initDb(); // Otherwise, open/create the database
    return _db!; // Return the ready database
  }

  Future<Database> _initDb() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, _databaseName);

    return await openDatabase(
      path,
      version: _databaseVersion,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE $tablename (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT,
            content TEXT,
            date DATETIME,
            imagename TEXT
          )
        ''');
      },
    );
  }

  Future<int> insert(Diary diary) async {
    final db = await database;
    final data = diary.toMap();
    data.remove('id');
    return await db.insert(tablename, data);
  }

  Future<Diary?> getDiary(int id) async {
    final db = await database;
    final results = await db.query(
      tablename,
      where: 'id = ?',
      whereArgs: [id],
    );

    if (results.isNotEmpty) {
      return Diary.fromMap(results.first);
    }
    return null;
  }

  Future<List<Diary>> getAllDiaries() async {
    final db = await database;
    final results = await db.query(
      tablename,
      orderBy: 'date DESC',
      );

    return results.map((map) => Diary.fromMap(map)).toList();
  }

  Future<int> update(Diary diary) async {
    final db = await database;
    final data = diary.toMap();
    return await db.update(
      tablename,
      data,
      where: 'id = ?',
      whereArgs: [diary.id]
    );
  }

  Future<int> delete(int id) async {
    final db = await database;
    return await db.delete(
      tablename,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<int> deleteAll() async {
    final db = await database;
    return await db.delete(tablename);
  }

  Future<void> close() async {
    final db = await database;
    db.close();
  }
}