import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Scaffold(body: Center(child: Contador())),
    );
  }
}

class Contador extends StatefulWidget {
  const Contador({super.key});

  @override
  State<Contador> createState() => _ContadorState();
}

class _ContadorState extends State<Contador> {
  int cont = 0;

  void incrementar() {
    cont++;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text("Contador: $cont", style: TextStyle(fontSize: 30)),
        SizedBox(height: 15),
        ElevatedButton(
          onPressed: () {
            setState(() {
              incrementar();
            });
          },
          child: Icon(Icons.add),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.green, // color de fondo
            foregroundColor: Colors.white, // color del texto/icono
          ),
        ),
      ],
    );
  }
}
