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
        backgroundColor: Colors.deepOrangeAccent,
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
      child: Padding(
        padding: const EdgeInsets.only(top: 100),
        child: Column(
          children: [
            Text("Texto 1", style: TextStyle(fontSize: 15)),
            SizedBox(height: 10,),
            Text("Texto 2",style: TextStyle(fontSize: 14),),
            SizedBox(height: 10,),
            Text("Texto 3",style:TextStyle(fontSize: 14),),
          ],
        ),
      ),
    );
  }
}