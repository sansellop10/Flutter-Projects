import 'package:flutter/material.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

void main() {
  runApp(const MyApp());
}

/// MODELO
class Tarea {
  final int? id;
  final String titulo;

  Tarea({this.id, required this.titulo});

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'titulo': titulo,
    };
  }

  factory Tarea.fromMap(Map<String, dynamic> map) {
    return Tarea(
      id: map['id'],
      titulo: map['titulo'],
    );
  }
}

/// BASE DE DATOS
class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('tareas.db');
    return _database!;
  }

  Future<Database> _initDB(String fileName) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, fileName);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE tareas(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        titulo TEXT NOT NULL
      )
    ''');
  }

  Future<int> insertTarea(Tarea tarea) async {
    final db = await instance.database;
    return await db.insert('tareas', tarea.toMap());
  }

  Future<List<Tarea>> getTareas() async {
    final db = await instance.database;
    final result = await db.query('tareas');

    return result.map((json) => Tarea.fromMap(json)).toList();
  }

  Future<int> deleteTarea(int id) async {
    final db = await instance.database;
    return await db.delete(
      'tareas',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}

/// UI
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _controller = TextEditingController();
  List<Tarea> tareas = [];

  @override
  void initState() {
    super.initState();
    _loadTareas();
  }

  Future<void> _loadTareas() async {
    final data = await DatabaseHelper.instance.getTareas();
    setState(() {
      tareas = data;
    });
  }

  Future<void> _addTarea() async {
    if (_controller.text.isEmpty) return;

    final tarea = Tarea(titulo: _controller.text);
    await DatabaseHelper.instance.insertTarea(tarea);

    _controller.clear();
    _loadTareas();
  }

  Future<void> _deleteTarea(int id) async {
    await DatabaseHelper.instance.deleteTarea(id);
    _loadTareas();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("SQLite en Flutter")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: "Nueva tarea",
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: _addTarea,
              child: const Text("Agregar"),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: tareas.length,
                itemBuilder: (context, index) {
                  final tarea = tareas[index];
                  return ListTile(
                    title: Text(tarea.titulo),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete),
                      onPressed: () => _deleteTarea(tarea.id!),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}