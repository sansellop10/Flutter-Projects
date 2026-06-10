import 'package:flutter/material.dart';
import '../database/database_helper.dart';
import '../models/tarea.dart';

class AddEditScreen extends StatefulWidget {
  final Tarea? tarea;

  const AddEditScreen({super.key, this.tarea});

  @override
  State<AddEditScreen> createState() => _AddEditScreenState();
}

class _AddEditScreenState extends State<AddEditScreen> {
  final _tituloController = TextEditingController();
  final _descripcionController = TextEditingController();

  @override
  void initState() {
    super.initState();

    if (widget.tarea != null) {
      _tituloController.text = widget.tarea!.titulo;
      _descripcionController.text = widget.tarea!.descripcion;
    }
  }

  Future<void> _save() async {
    final titulo = _tituloController.text;
    final descripcion = _descripcionController.text;

    if (titulo.isEmpty || descripcion.isEmpty) return;

    if (widget.tarea == null) {
      await DatabaseHelper.instance.insertTarea(
        Tarea(titulo: titulo, descripcion: descripcion),
      );
    } else {
      await DatabaseHelper.instance.updateTarea(
        Tarea(
          id: widget.tarea!.id,
          titulo: titulo,
          descripcion: descripcion,
        ),
      );
    }

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.tarea != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? "Editar Tarea" : "Nueva Tarea"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _tituloController,
              decoration: const InputDecoration(labelText: "Título"),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _descripcionController,
              decoration: const InputDecoration(labelText: "Descripción"),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _save,
              child: const Text("Guardar"),
            )
          ],
        ),
      ),
    );
  }
}