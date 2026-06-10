import 'package:flutter/material.dart';
import 'dart:math';

import 'package:piedra_papel_tijera/widget/boton_pesonalizado.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  var puntosJugador = 0;
  var puntosBot = 0;
  var eleccionJugador = "";
  var eleccionBot = "";
  var resultado = "Piedra Papel o Tijera";
  var estadoJugable = true;

  void _flujoJuego(String eleccion) async {
    estadoJugable = false;
    eleccionJugador = eleccion;
    _generarRespuestaBot();
    _compararResultados();
    await Future.delayed(Duration(seconds: 3));
    setState(() {
      resultado = "Piedra Papel o Tijera";
    });

    estadoJugable = true;
  }

  void _generarRespuestaBot() {
    Random random = Random();

    var numeroRespuesta = random.nextInt(2);

    switch (numeroRespuesta) {
      case 0:
        eleccionBot = "piedra";
        break;
      case 1:
        eleccionBot = "papel";
      default:
        eleccionBot = "tijera";
    }
  }

  void _compararResultados() {
    if (eleccionJugador == "piedra" && eleccionBot == "piedra") {
      setState(() {
        resultado = "El bot ha elegido $eleccionBot, Empate";
      });
    } else if (eleccionJugador == "piedra" && eleccionBot == "papel") {
      setState(() {
        resultado = "El bot ha elegido $eleccionBot, Pierdes";
        puntosBot++;
      });
    } else if (eleccionJugador == "piedra" && eleccionBot == "tijera") {
      setState(() {
        resultado = "El bot ha elegido $eleccionBot, Ganas";
        puntosJugador++;
      });
    } else if (eleccionJugador == "papel" && eleccionBot == "piedra") {
      setState(() {
        resultado = "El bot ha elegido $eleccionBot, Ganas";
        puntosJugador++;
      });
    } else if (eleccionJugador == "papel" && eleccionBot == "papel") {
      setState(() {
        resultado = "El bot ha elegido $eleccionBot, Empate";
      });
    } else if (eleccionJugador == "papel" && eleccionBot == "tijera") {
      setState(() {
        resultado = "El bot ha elegido $eleccionBot, Pierdes";
        puntosBot++;
      });
    } else if (eleccionJugador == "tijera" && eleccionBot == "piedra") {
      setState(() {
        resultado = "El bot ha elegido $eleccionBot, Pierdes";
        puntosBot++;
      });
    } else if (eleccionJugador == "tijera" && eleccionBot == "papel") {
      setState(() {
        resultado = "El bot ha elegido $eleccionBot, Ganas";
        puntosJugador++;
      });
    } else {
      setState(() {
        resultado = "El bot ha elegido $eleccionBot, Empate";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsetsGeometry.all(20),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text(
                  "Jugador: $puntosJugador",
                  style: TextStyle(
                    fontSize: 20,
                    color: const Color.fromARGB(255, 184, 198, 206),
                  ),
                ),
                Text(
                  "Bot: $puntosBot",
                  style: TextStyle(
                    fontSize: 20,
                    color: const Color.fromARGB(255, 184, 198, 206),
                  ),
                ),
              ],
            ),
            Spacer(),
            Text(
              resultado,
              style: TextStyle(
                fontSize: 50,
                color: const Color.fromARGB(255, 184, 198, 206),
              ),
            ),

            //SizedBox(height: 50),
            Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: () {
                    if (estadoJugable) {
                      _flujoJuego("piedra");
                    }
                  },
                  icon: const Text("🪨", style: TextStyle(fontSize: 40)),
                ),
                IconButton(
                  onPressed: () {
                    if (estadoJugable) {
                      _flujoJuego("papel");
                    }
                  },
                  icon: const Text("📄", style: TextStyle(fontSize: 40)),
                ),
                IconButton(
                  onPressed: () {
                    if (estadoJugable) {
                      _flujoJuego("tijera");
                    }
                  },
                  icon: const Text("✂️", style: TextStyle(fontSize: 40)),
                ),
              ],
            ),
          ],
        ),
      ),
      floatingActionButton: BotonPesonalizado(
        onPressed: (){
          if(estadoJugable){
            Navigator.pop(context);

          }
        }, 
        icon: Icons.exit_to_app, 
        backgroundColor: const Color.fromARGB(255, 184, 198, 206)
      ),
    );
  }
}
