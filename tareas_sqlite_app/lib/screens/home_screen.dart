import 'package:flutter/material.dart';
import '../database/database_helper.dart';
import '../models/tarea.dart';
import 'add_edit_screen.dart';
import 'details_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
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

  Future<void> _delete(int id) async {
    await DatabaseHelper.instance.deleteTarea(id);
    _loadTareas();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Mis Tareas")),
      body: tareas.isEmpty
          ? const Center(child: Text("No hay tareas"))
          : ListView.builder(
              itemCount: tareas.length,
              itemBuilder: (context, index) {
                final tarea = tareas[index];
                return ListTile(
                  title: Text(tarea.titulo),
                  onTap: () async {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DetailScreen(tarea: tarea),
                      ),
                    );
                    _loadTareas();
                  },
                  trailing: IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () => _delete(tarea.id!),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const AddEditScreen(),
            ),
          );
          _loadTareas();
        },
      ),
    );
  }
}