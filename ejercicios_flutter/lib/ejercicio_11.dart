import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: PrimeraPantalla());
  }
}

class PrimeraPantalla extends StatefulWidget {
  const PrimeraPantalla({super.key});

  @override
  State<PrimeraPantalla> createState() => PrimeraPantallaState();
}

class PrimeraPantallaState extends State<PrimeraPantalla> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Primera Pantalla")),
      backgroundColor: const Color.fromARGB(255, 249, 253, 123),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => SegundaPantalla()),
            );
          },
          style: ButtonStyle(
            backgroundColor: WidgetStateProperty.all(Colors.blueAccent),
          ),
          child: Icon(Icons.navigate_next),
        ),
      ),
    );
  }
}

class SegundaPantalla extends StatefulWidget {
  const SegundaPantalla({super.key});

  @override
  State<SegundaPantalla> createState() => _SegundaPantallaState();
}

class _SegundaPantallaState extends State<SegundaPantalla> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Segunda Pantalla"),),
      backgroundColor: const Color.fromARGB(255, 244, 103, 103),
      body: Center(
        child: ElevatedButton(
          onPressed: (){
            Navigator.pop(context);
          },
          style:ButtonStyle(
            backgroundColor: WidgetStateProperty.all(Colors.lightGreen)
          ) ,
          child: Icon(Icons.navigate_before)

        ),
      ),
    );
  }
}
