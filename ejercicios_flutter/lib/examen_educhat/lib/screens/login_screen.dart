import 'package:flutter/material.dart';
import 'package:examen_educhat/widgets/login_area.dart';

///Clase [LoginScreen] que se encarga de mostrar una pantalla de inicio de sesion para poder acceder a la app
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  
  ///Widget que contiene el elemento
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          ///Trozo de codigo que se encarga de mostrar los logos de la generalitat, aules y el ceed
          Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  ///Logo de la generalitat
                  Image.asset(
                    "/home/alumno1/Documents/flutter_chat/lib/assets/logo_gva_negro.png",
                    height: 200,
                  ),
                  ///Logo de Aules
                  Image.asset(
                    "assets/cropped-Logo_Portaledu-1.png",
                    height: 200,
                  ),
                ],
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  ///Logo del ceed
                  Image.asset(
                    "../assets/cropped-MicrosoftTeams-image.png",
                    height: 200,
                  ),
                ],
              ),
            ],
          ),
          ///Componente [LoginArea] importado para mostrar el formulario
          LoginArea()
        ],
      ),
    );
  }
}
