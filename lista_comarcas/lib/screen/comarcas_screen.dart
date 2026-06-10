import 'package:flutter/material.dart';
import 'package:lista_comarcas/models/comarca.dart';
import 'package:lista_comarcas/models/provincia.dart';
import 'package:lista_comarcas/data/data.dart';
import 'package:lista_comarcas/screen/info_comarca_screen.dart';

class ComarcasScreen extends StatefulWidget {
  final Provincia provincia;

  const ComarcasScreen({super.key, required this.provincia});

  @override
  State<ComarcasScreen> createState() => _ComarcasScreenState();
}

class _ComarcasScreenState extends State<ComarcasScreen> {
  @override
  Widget build(BuildContext context) {
    List<Comarca> listaComarcas =
        comarcasPorProvincia[widget.provincia.nombre] ?? [];
    return Scaffold(
      appBar: AppBar(title: Text("Comarcas de ${widget.provincia.nombre}")),
      body: Padding(
        padding: EdgeInsetsGeometry.all(20),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: listaComarcas.length,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder:(_)=> InfoComarcaScreen(comarca: listaComarcas[index])
                        ),
                      );
                    },
                    child: Card(
                      child: ListTile(title: Text(listaComarcas[index].nombre)),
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
