import 'package:flutter/material.dart';


///Pantalla [HelpScreen] que muestra información de ayuda sobre la aplicación.
class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

  ///Construye el widget de la pantalla de ayuda.
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Text("Pantalla de ayuda"),
            SizedBox(width: 10,),
            Icon(Icons.help_outline)
          ],
        )
      ),
      ///Muestra información de ayuda en la pantalla. Una breve descripción de la aplicación y
      ///una instrucción sobre cómo usar la función de entrada por voz.
      body: Padding(
        padding: EdgeInsets.all(60),
        child:Column(
          children: [
            ListTile(
            leading: Icon(Icons.info),
            title: Text("Actividad Evaluable 2 Modulo Desarrollo de Interfaces"),
            subtitle: Text("Aplicacion de mensajeria desarollada con el framework de Flutter"),
          ),
          ListTile(
            leading: Icon(Icons.mic),
            title: Text("Entrada por voz"),
            subtitle: Text("Presiona el botón de micro para iniciar la grabación del habla."),
          ),
          ],
        ) 
      )
    );
  }
}