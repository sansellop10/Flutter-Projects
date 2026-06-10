import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: 
        PrimeraPantalla()
    );
  }
}

class PrimeraPantalla extends StatefulWidget {
  const PrimeraPantalla({super.key});

  @override
  State<PrimeraPantalla> createState() => _PrimeraPantallaState();
}

class _PrimeraPantallaState extends State<PrimeraPantalla> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Primera Pantalla"),),
      body: Center(
        child: ElevatedButton(
          onPressed: (){
          
          },
          style: ButtonStyle(
            backgroundColor: WidgetStateProperty.all(Colors.blue)
          ),
          child: Icon(Icons.navigate_next)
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
      backgroundColor: const Color(0xFF51B1FF),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: (){
                Navigator.push(
                  context, 
                  MaterialPageRoute(builder: (_)=>TerceraPantalla()));
              },
              style: ButtonStyle(
              backgroundColor: WidgetStateProperty.all(Colors.amberAccent)
            ),
            child: Icon(Icons.navigate_next)),
            SizedBox(height: 20,),
            ElevatedButton(
              onPressed: (){
                Navigator.pop(context);
              },
              style: ButtonStyle(
                backgroundColor: WidgetStateProperty.all(Colors.deepOrangeAccent)
              ),
              child: Icon(Icons.navigate_before)
              )
          ],
        )
      ),
    );
  }
}

class TerceraPantalla extends StatefulWidget {
  const TerceraPantalla({super.key});

  @override
  State<TerceraPantalla> createState() => _TerceraPantallaState();
}

class _TerceraPantallaState extends State<TerceraPantalla> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Tercera Pantalla"),),
      backgroundColor: Colors.lightGreenAccent,
      body: Center(
        child: ElevatedButton(
          onPressed: (){
            Navigator.pop(context);
          },
          style: ButtonStyle(
            backgroundColor: WidgetStateProperty.all(Colors.redAccent)
          ),
          child: Icon(Icons.navigate_before)
        ),
      ),
    );
  }
}