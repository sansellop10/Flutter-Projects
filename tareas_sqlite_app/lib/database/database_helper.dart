import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/tarea.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('tareas.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE tareas (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        titulo TEXT NOT NULL,
        descripcion TEXT NOT NULL
      )
    ''');
  }

  // CREATE
  Future<int> insertTarea(Tarea tarea) async {
    final db = await instance.database;
    return await db.insert('tareas', tarea.toMap());
  }

  // READ
  Future<List<Tarea>> getTareas() async {
    final db = await instance.database;
    final result = await db.query('tareas', orderBy: 'id DESC');

    return result.map((map) => Tarea.fromMap(map)).toList();
  }

  // UPDATE
  Future<int> updateTarea(Tarea tarea) async {
    final db = await instance.database;

    return await db.update(
      'tareas',
      tarea.toMap(),
      where: 'id = ?',
      whereArgs: [tarea.id],
    );
  }

  // DELETE
  Future<int> deleteTarea(int id) async {
    final db = await instance.database;

    return await db.delete(
      'tareas',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}