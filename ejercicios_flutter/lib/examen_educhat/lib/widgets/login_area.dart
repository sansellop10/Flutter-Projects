import 'package:flutter/material.dart';
import 'package:examen_educhat/screens/contact_screen.dart';


///Clase [LoginArea] que contiene el widget del formulario de inicio de sesion
class LoginArea extends StatefulWidget {
  const LoginArea({super.key});

  @override
  State<LoginArea> createState() => _LoginAreaState();
}

class _LoginAreaState extends State<LoginArea> {
  ///Controlador [_formKey] del formulario
  final _formKey = GlobalKey<FormState>();

  /// Controlador [_nameController] para el campo de usuario
  final _nameController = TextEditingController();

  /// Controlador [_passController] para el campo de contraseña
  final _passController = TextEditingController();
  

  ///Widget que contiene el area de formulario para el inicio de sesion
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(100),
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                border: BoxBorder.all(),
              ),
              child: Padding(
                padding: EdgeInsetsGeometry.all(16),

                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  ///Campo del formulario para el usuario
                  children: [
                    Text("Nombre de usuario o correo electrónico"),
                    TextFormField(
                      controller: _nameController,
                      decoration: InputDecoration(border: OutlineInputBorder()),

                      /// Validador para el campo usuario y que coincida con la establecida por defecto
                      validator: (valeu) {
                        if (valeu != "alumno1") {
                          return "Usaurio incorrecto";
                        }
                        return null;
                      },
                    ),

                    SizedBox(height: 40),

                    /// Campo del formulario para la contraseña
                    Text("Contraseña"),
                    TextFormField(
                      controller: _passController,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        suffixIcon: Icon(Icons.remove_red_eye_outlined),
                      ),

                      /// Validador para el campo de contraseña coincida con la de por defecto
                      validator: (valeu) {
                        if (valeu != "alumno1") {
                          return "Contraseña incorrecta";
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 40),

                    ///Boton para acceder a la app
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Tooltip(
                          message: "Acceder",
                          child: TextButton(
                            onPressed: () {
                              ///si el [_formKey] es correcto navega a la app
                              if (_formKey.currentState!.validate()) {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => ContactScreen(),
                                  ),
                                );
                              }
                            },
                            style: ButtonStyle(
                              backgroundColor: WidgetStatePropertyAll(
                                const Color.fromARGB(255, 80, 129, 202),
                              ),
                            ),
                            child: Text(
                              "Acceder",
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
