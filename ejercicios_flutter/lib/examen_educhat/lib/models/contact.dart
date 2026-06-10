import 'package:examen_educhat/models/message.dart';

///Clase [Contact] que modela la informacion de un contacto


class Contact {
  ///Atributo [name] guarda el nombre del contacto
  ///Atributo [phoneNumber] guarda el numero de telefono del contacto
  ///Atributo [messages] guarda una lista de los mensajes del contacto
  ///Atributo [totalOwnMessages] guarda el total de mensajes enviados a ese contacto
  
  final String name;
  final String phoneNumber;
  List<Message> messages = [];
  int totalOwnMessages = 0;
  

  ///Constructode de la clase [Contact] que guarda como obligatorios el [name] y su numero de [phoneNumber]

  Contact({
  	required this.name,
   	required this.phoneNumber,
    
  });
}

