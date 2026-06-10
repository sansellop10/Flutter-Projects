import 'package:flutter/material.dart';
import 'package:examen_educhat/models/contact.dart';
import 'package:flutter/services.dart';


/// Pantalla para añadir un nuevo contacto.
///
/// Permite al usuario introducir el nombre y número de teléfono de un contacto,
/// valida los datos y devuelve un objeto [Contact] a la pantalla anterior.
class AddContactScreen extends StatefulWidget {
  const AddContactScreen({super.key});

  @override
  State<AddContactScreen> createState() => _AddContactScreenState();
}

class _AddContactScreenState extends State<AddContactScreen> {
  /// Clave para manejar el estado del formulario
  final _formKey = GlobalKey<FormState>();
  /// Controlador para el campo de nombre
  final _nameController = TextEditingController();
  /// Controlador para el campo de número de teléfono
  final _phoneController = TextEditingController();
  
  /// Guarda el contacto si el formulario es válido.
  ///
  /// Crea un objeto [Contact] con los datos introducidos
  /// y lo devuelve usando `Navigator.pop`.
  void _saveContact(){
    if(_formKey.currentState!.validate()){

      Navigator.pop(context, Contact(name: _nameController.text, phoneNumber: _phoneController.text));
    }

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      /// Barra de la pantalla con título
      appBar: AppBar(title: Text("Añadir nuevo contacto")),
      /// Cuerpo de la pantalla con formulario para añadir contacto
      body: Padding(
        padding: const EdgeInsets.all(100),
        child: Form(key: _formKey, child: Column(
          children: [
            /// Campo de texto para el nombre del contacto
            TextFormField(
              controller: _nameController,
              decoration: InputDecoration(
                labelText: "Nombre",
                icon: Icon(Icons.person),
                border: OutlineInputBorder(),
              ),
              /// Validador para el campo de nombre
              validator: (valeu){
                if(valeu == null || valeu.isEmpty){
                  return "Introduce nombre del contacto otra vez";
                }
                return null;
              }
            ),
            SizedBox(height: 40,),
            /// Campo de texto para el número de teléfono del contacto
            TextFormField(
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(9), 
              ],
              controller: _phoneController,
              decoration: InputDecoration(
                labelText: "Numero de telefono",
                icon:Icon(Icons.phone_android),
                border: OutlineInputBorder(),
              ),
              /// Validador para el campo de número de teléfono
              validator: (valeu){
                if(valeu == null || valeu.isEmpty){
                  return "Introduce el numero de telefono otra vez";
                }else if(valeu.length != 9){
                  return "Introduce un numero de telefono valido";
                }
                return null;
              }
            ),
            SizedBox(height: 40,),
            ///Boton para guardar el contacto
            Tooltip(
              message: "Guardar contacto",
              child: ElevatedButton(
                onPressed: _saveContact,
                style: ButtonStyle(backgroundColor: WidgetStatePropertyAll(const Color(0xFF008069),)),
                child: Text("Añadir contacto", style: TextStyle(color:Colors.white),),
              ),
            )
          ],
        )),
      ),
    );
  }
}
