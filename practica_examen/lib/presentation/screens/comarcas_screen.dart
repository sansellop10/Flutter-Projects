import 'package:practica_examen/domain/entities/comarca_simple.dart';
import 'package:practica_examen/repo_singleton.dart';
import 'package:flutter/material.dart';

class ComarcasScreen extends StatelessWidget {
  // Acceso al repositorio a través del Singleton
  // Obtenemos con él un Future con la lista de comarcas
  final Future<List<ComarcaSimple>?> _comarcasFuture = RepoSingleton().repo
      .getComarcas("Alacant");

  ComarcasScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Comarcas d'Alacant")),
      body: FutureBuilder(
        future: _comarcasFuture,
        builder: (context, asyncSnapshot) {
          if (asyncSnapshot.connectionState == ConnectionState.waiting) {
            // Barra de progreso circular mientras se está cargando
            return const Center(child: CircularProgressIndicator());
          }

          // Si el snapshot contiene algun error
          if (asyncSnapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  "Se ha producido un error: ${asyncSnapshot.error}",
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }

          // Si llegamos aquí, miramos si el snapshot contiene datos
          final lista = asyncSnapshot.data ?? const <ComarcaSimple>[];

          // Si no contiene datos lo indicamos
          if (lista.isEmpty) {
            return const Center(child: Text("No se han encontrado comarcas"));
          }

          // TO-DO:
          // Si contiene datos, generamos la lista de tarjetas
          // Seguramente tendremos que generar un widget personalizat para las
          // tarjetas
          return Placeholder();
        },
      ), ////
    );
  }
}
