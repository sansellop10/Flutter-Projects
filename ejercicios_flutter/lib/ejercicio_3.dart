import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Scaffold(
        backgroundColor:Colors.amber,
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
    return Container(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Hola mundo"),
          SizedBox(width: 20,),
          TextButton(onPressed: (){print("Boton pulsado");}, child: Text("Pulsame"))
        ],
      ),
    );
  }
}