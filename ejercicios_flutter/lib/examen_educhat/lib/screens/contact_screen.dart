import 'package:flutter/material.dart';
import 'package:examen_educhat/screens/add_contact_screen.dart';
import 'package:examen_educhat/widgets/circle_button.dart';
import 'package:examen_educhat/models/contact.dart';
import 'package:examen_educhat/screens/chat_screen.dart';

/// Clase [ContactScreen] que representa la pantalla de contactos.
class ContactScreen extends StatefulWidget {
  const ContactScreen({super.key});

  @override
  State<ContactScreen> createState() => _ContactScreenState();
}

class _ContactScreenState extends State<ContactScreen> {
  List<Contact> contacts = [];

  /// Método para agregar un contacto a la lista.
  void _addToList(Contact contact) {
    setState(() {
      contacts.add(contact);
    });
  }
  /// Método para navegar a la pantalla de agregar contacto y manejar el resultado.
  void _addContact() async{
    final contact = await Navigator.push<Contact>(
      context, MaterialPageRoute(
        builder: (context) => const AddContactScreen()
        )
      );
    if(contact != null){
     _addToList(contact);
    }
  }
  /// Construye el widget de la pantalla de contactos.
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEFEAE2),
      appBar: AppBar(

        title: Row(
          mainAxisAlignment: MainAxisAlignment.center, // Centra el contenido
          children: const [
            Text("Contactos"),
            SizedBox(width: 10,),
            Icon(Icons.contact_page_rounded),
          ],
        ),
      ),
      /// Cuerpo de la pantalla que muestra la lista de contactos.
      body:ListView.builder(
        itemCount: contacts.length,
              itemBuilder: (context, index) {
                return Card(
              
                  margin:
                    const EdgeInsets.symmetric(horizontal: 100, vertical: 10),
                  child: ListTile(
                    leading: const Icon(Icons.person,size: 40,),
                    
                    title: Align(
                      alignment: Alignment.centerLeft,
                      child: 
                        Column(
                          children: [
                            Text(contacts[index].name, style: TextStyle(fontSize: 25),),
                            SizedBox(width: 100,),
                            Text("tel. ${contacts[index].phoneNumber}")
                          ],
                        ),
                    ),
                    onTap: () {
                      Contact contact = contacts[index];
                      Navigator.push(context, MaterialPageRoute(builder: (_) => ChatScreen(contact: contact,)));
                    },
                  ),
                );
              },
      ),
      ///Boton para añadir un nuevo contacto.
      floatingActionButton: Tooltip(
        message: "Añadir contacto",
        child: CircleButton(
        icon: Icons.add,
        onPressed:_addContact,
        ),
      )
    );
  }
}
