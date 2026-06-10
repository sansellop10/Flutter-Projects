import 'package:flutter/material.dart';
import '../models/tarea.dart';

class DetailScreen extends StatelessWidget {
  final Tarea tarea;

  const DetailScreen({super.key, required this.tarea});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(tarea.titulo)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Text(
          tarea.descripcion,
          style: const TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}