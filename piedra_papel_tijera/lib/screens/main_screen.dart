import 'package:flutter/material.dart';
import 'package:piedra_papel_tijera/screens/game_screen.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsetsGeometry.all(30),
        child: Center(
          child: Column(
            children: [
              SizedBox(height: 45),
              Text(
                "Piedra Papel o Tijera",
                style: TextStyle(
                  fontSize: 50,
                  color: const Color.fromARGB(255, 184, 198, 206),
                ),
              ),
              SizedBox(height: 100),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (_)=>GameScreen()));
                }, 
                child: Text("Nueva partida")
              ),
            ],
          ),
        ),
      ),
    );
  }
}
