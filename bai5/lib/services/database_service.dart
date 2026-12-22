import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';
import '../models/user_model.dart';

class DatabaseService {
  // ---- Singleton ----
  static final DatabaseService _instance = DatabaseService._internal();
  factory DatabaseService() => _instance;
  DatabaseService._internal();

  static Database? _database;

  Future<Database> get database async {
    _database ??= await initDatabase();
    return _database!;
  }

  Future<Database> initDatabase() async {
    final dir = await getApplicationDocumentsDirectory();
    final dbPath = join(dir.path, 'users.db');
    return openDatabase(
      dbPath,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE Users (
            id TEXT PRIMARY KEY,
            name TEXT,
            email TEXT,
            age INTEGER
          )
        ''');
      },
    );
  }

  // ---- CRUD ----
  Future<void> insertUser(UserModel user) async {
    final db = await database;
    await db.insert('Users', user.toMap(),
        conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<List<UserModel>> getUsers() async {
    final db = await database;
    final rows = await db.query('Users', orderBy: 'name ASC');
    return rows.map((row) => UserModel.fromJson(row)).toList();
  }

  Future<void> editUser(UserModel user) async {
    final db = await database;
    await db.update('Users', user.toMap(),
        where: 'id = ?', whereArgs: [user.id]);
  }

  Future<void> deleteUser(String id) async {
    final db = await database;
    await db.delete('Users', where: 'id = ?', whereArgs: [id]);
  }
}
