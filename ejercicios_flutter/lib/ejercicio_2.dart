import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(body: Contenido()),
    );
  }
}

class Contenido extends StatelessWidget {
  const Contenido({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child:Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 50),
            child: Text("Hola"),
          ),
          SizedBox(height: 100),
          ElevatedButton(onPressed: (){print("BotonPulsado");}, child: Text("Pulsame"))
        ],
      )
    );
    
  }
}