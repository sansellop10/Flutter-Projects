import 'package:flutter/material.dart';
import 'package:mi_componente/mi_componente.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Demo componente")),
      body: Center(
        child: MiBoton(
          texto: "Pulsa aquí",
          onPressed: () {
            print("Botón del package pulsado");
          },
        ),
      ),
    );
  }
}
