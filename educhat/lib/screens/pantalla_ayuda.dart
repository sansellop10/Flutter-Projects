import 'package:flutter/material.dart';

class PantallaAyuda extends StatelessWidget {
  const PantallaAyuda({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Manual de usuario')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          ListTile(
            leading: Icon(Icons.info),
            title: Text("Actividad Evaluable 2 Modulo Desarrollo de Interfazez"),
            subtitle: Text("Aplicacion "),
          ),
          ListTile(
            leading: Icon(Icons.mic),
            title: Text("Entrada por voz"),
            subtitle: Text("Presiona el botón de micro para iniciar la grabación del habla."),
          ),
        ],
      ),
    );
  }
}
