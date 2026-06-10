  import 'package:flutter/material.dart';

  void main() {
    runApp(const MyApp());
  }

  class MyApp extends StatelessWidget {
    const MyApp({super.key});

    @override
    Widget build(BuildContext context) {
      return MaterialApp(
        home:PrimeraPantalla()
      );
    }
  }

  class PrimeraPantalla extends StatefulWidget {
    const PrimeraPantalla({super.key});

    @override
    State<PrimeraPantalla> createState() => _PrimeraPantallaState();
  }

  class _PrimeraPantallaState extends State<PrimeraPantalla> {

     final TextEditingController _controller = TextEditingController();

    @override
    Widget build(BuildContext context) {
      return Scaffold(
        backgroundColor: const Color.fromARGB(255, 155, 219, 249),
        appBar: AppBar(title: Text("Primera Pantalla"),),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Text(
                  "Introduce tu nombre",
                  style: TextStyle(
                    fontSize: 20
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 30, right: 30),
                child: TextField(
                  controller: _controller,
                  decoration: InputDecoration(
                    hintText: "Introduce tu nombre",
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.person)
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: ElevatedButton(
                  onPressed: (){
                    String name = _controller.text.trim();
                    if(name.isNotEmpty){
                      Navigator.push(context,
                        MaterialPageRoute(builder: (_)=>SegundaPantalla(name: name,)));
                    }

                  },
                  style: ButtonStyle(
                    foregroundColor: WidgetStateProperty.all(Colors.white),
                    backgroundColor: WidgetStateProperty.all(Colors.deepOrangeAccent)
                  ),
                  child: Text("Ir a pantalla 2")
                  ),
              )
            ],
          ),
        ),
      );
    }
  }

  class SegundaPantalla extends StatelessWidget {
    final String name;
  const SegundaPantalla({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Segunda Pantalla"),),
      backgroundColor: const Color.fromARGB(255, 168, 199, 215),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Text(
                "Hola $name",
                style: TextStyle(
                  fontSize: 20,
                  color: const Color.fromARGB(255, 62, 199, 57)
                ),
              ),
            ),
            ElevatedButton(
              onPressed: (){
                Navigator.pop(context);
              },
              child: Text("Volver a la pagina anterior")
             )
          ],
        ),
      ),
    );
  }
}