import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text("Ejercicio 7"),
          backgroundColor: Colors.cyan[200],
        ),
        body: Center(
          child: Contenido(),
        ),
      ),
    );
  }
}

class Contenido extends StatelessWidget {
  const Contenido({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text("Este es el ejercicio 7"),
        Spacer(flex: 1,),
        ElevatedButton(onPressed: (){print("Este es el ejercicio numero 7");}, child: Icon(Icons.add_reaction_rounded))
      ],
    );
  }
}