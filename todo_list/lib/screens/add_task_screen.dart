import 'package:flutter/material.dart';
import 'package:todo_list/models/tarea.dart';
import 'package:todo_list/widgets/widget_button.dart';

class AddTaskScreen extends StatefulWidget {
  const AddTaskScreen({super.key});
  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  final controladorNombre = TextEditingController();
  final controladorDescripcion = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Añadir tarea")),
      body: Padding(
        padding: EdgeInsets.only(left: 30, right: 30, top: 50),
        child: Column(
          children: [
            Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: controladorNombre,
                    decoration: InputDecoration(labelText: "Nombre de la tarea"),
                    validator: (valor) {
                      if (valor == null || valor.isEmpty) {
                        return "Introduce la tarea otra vez";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 30,),
                  TextFormField(
                    controller: controladorDescripcion,
                    decoration: InputDecoration(labelText: "Descripcion"),
                    
                  )
                ],
              ),
            ),
            SizedBox(height: 30),
            WidgetButton(
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  Tarea tarea = Tarea(controladorNombre.text, controladorDescripcion.text);
                  Navigator.pop(context,tarea);
                }
              },
              icono: Icons.save,
            ),

            Image.asset("lib/assets/photo.jpg", height: 250,)
          ],
        ),
      ),
    );
  }
}
