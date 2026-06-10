import 'package:flutter/material.dart';
import 'package:lista_comarcas/data/data.dart';
import 'package:lista_comarcas/screen/comarcas_screen.dart';

class ProvinciasScreen extends StatefulWidget {
  const ProvinciasScreen({super.key});

  @override
  State<ProvinciasScreen> createState() => _ProvinciasScreenState();
}

class _ProvinciasScreenState extends State<ProvinciasScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Provincias de la comunidad")),
      body: Padding(
        padding: EdgeInsetsGeometry.all(20),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: provincias.length,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ComarcasScreen(provincia: provincias[index])
                          )
                        );
                    },
                    child: Card(
                      child: ListTile(
                        title: Text(provincias[index].nombre),
                        subtitle: Text(
                          provincias[index].img ?? "Imagen no disponible",
                        ),
                      ),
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
