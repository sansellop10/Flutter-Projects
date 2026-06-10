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
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          decoration: BoxDecoration(
            color: Colors.teal
          ),
          width: 100,
          height: 100,
        ),
        Container(
          decoration: BoxDecoration(
            color: Colors.deepOrangeAccent
          ),
          width: 100,
          height: 100,
        ),
        Container(
          decoration: BoxDecoration(
            color: Colors.green
          ),
          width: 100,
          height: 100,
        ),
      ],
    );
  }
}