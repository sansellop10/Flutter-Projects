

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
            child: MostrarTexto(),
          ),
        ),
      );
    }
  }

  class MostrarTexto extends StatefulWidget {
    const MostrarTexto({super.key});

    @override
    State<MostrarTexto> createState() => _MostrarTextoState();
  }

  class _MostrarTextoState extends State<MostrarTexto> {
    bool flag = true;

    void cambiarEstado(){
      flag = !flag;
    }
    @override
    Widget build(BuildContext context) {
      return Row(
        
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ElevatedButton(
            onPressed:(){
              setState(() {
                cambiarEstado();
              });
            } ,
            // cuando se pulsa cambia el estado
            child: const Text('Púlsame'),
          ),
          const SizedBox(height: 20),
          if (flag) // si _mostrar es true, mostramos el texto
            Text(
              '¡Hola! Has pulsado el botón',
              style: TextStyle(fontSize: 24, color: Colors.blue),
            ),
        ],
      );
    }
  }