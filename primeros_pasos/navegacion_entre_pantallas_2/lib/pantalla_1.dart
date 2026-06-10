import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      home: Scaffold(
        body: body(),
      ),
    );
  }

  Widget body() {
    return Container(
        color: Colors.blue,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.max,
            crossAxisAlignment:CrossAxisAlignment.center,
            children: [
              Text("Hola mundo"),
              ElevatedButton(
                onPressed: (){
                  Navigator.push(context, 
                    MaterialPageRoute(builder: (_)=>pantalla_2())
                  )
                },
                child: Text("Pulsame para pasar a la siguiente pantalla"))
              
            ],
          ),
        ),
      );
  }
}

