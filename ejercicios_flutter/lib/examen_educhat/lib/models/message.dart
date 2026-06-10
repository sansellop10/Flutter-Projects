///Clase [Message] que guarda la informacion de los mensajes enviados
class Message {
  ///Atributo [text] que guarda el texto del mensaje
  ///Atributo [owner] que guarad si tu eres el propietario del mensaje o no
  ///Atributo [date] que guarda la fecha de envio del mensaje
  ///Atributo [type] que guarda el tipo de mensaje

  final String text;
  final bool owner;
  final DateTime date;
  final String type;

  ///Constructor de la clase [Message] que guarda como obligatoria los atributos
  ///[text], [owner], [date] y establece el [type] como text

  Message({
    required this.text,
    required this.owner,
    required this.date,
    this.type = 'text',
  });
}
