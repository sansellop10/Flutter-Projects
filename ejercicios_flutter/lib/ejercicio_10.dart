import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Scaffold(body: Center(child: MostrarNombre())),
    );
  }
}

class MostrarNombre extends StatefulWidget {
  const MostrarNombre({super.key});

  @override
  State<MostrarNombre> createState() => _MostrarNombreState();
}

class _MostrarNombreState extends State<MostrarNombre> {
  final TextEditingController controller = TextEditingController();
  String? nombre;
  bool estado = false;

  void cambiarEstado() {
    estado = !estado;
    nombre = controller.text;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Padding(
          padding: const EdgeInsets.all(30),
          child: TextField(
            controller: controller,
            decoration: const InputDecoration(
              hintText: "Introduce tu nombre",
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.person),
            ),
          ),
        ),
        const SizedBox(height: 20),
        ElevatedButton(
          onPressed: () {
            setState(() {
              cambiarEstado();
            });
          },
          child: const Text("Pulsar"),
        ),
        const SizedBox(height: 20),
        if (estado && nombre != null && nombre!.isNotEmpty)
          Text(
            "Hola $nombre",
            style: const TextStyle(fontSize: 20, color: Colors.lightBlue),
          ),
      ],
    );
  }
}






/*No funciona del todo */