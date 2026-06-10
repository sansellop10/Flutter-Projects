import 'package:practica_examen/presentation/screens/comarcas_screen.dart';
import 'package:practica_examen/presentation/screens/infocomarca_general.dart';
import 'package:practica_examen/presentation/screens/provincias_screen.dart';
import 'package:flutter/material.dart';

class LauncherScreen extends StatelessWidget {
  const LauncherScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Nuestras comarcas")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.push<void>(
                  context,
                  MaterialPageRoute<void>(
                    builder: (BuildContext context) => ProvinciasScreen(),
                  ),
                );
              },
              child: const Text("Pantalla Provincias"),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.push<void>(
                  context,
                  MaterialPageRoute<void>(
                    builder: (BuildContext context) => ComarcasScreen(),
                  ),
                );
              },
              child: const Text("Pantalla Comarcas"),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.push<void>(
                  context,
                  MaterialPageRoute<void>(
                    builder: (BuildContext context) => ProvinciasScreen(),
                  ),
                );
              },
              child: const Text("Pantalla Provincias"),
            ),

            ElevatedButton(
              onPressed: () {
                Navigator.push<void>(
                  context,
                  MaterialPageRoute<void>(
                    builder: (BuildContext context) => ComarcasScreen(),
                  ),
                );
              },
              child: const Text("Pantalla Comarcas"),
            ),
          ],
        ),
      ),
    );
  }
}
