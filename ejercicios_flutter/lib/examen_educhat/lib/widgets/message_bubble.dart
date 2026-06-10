import 'package:flutter/material.dart';
import 'package:examen_educhat/models/message.dart';
import 'package:intl/intl.dart';


/// Widget personalizado [MessageBubble] que representa una burbuja de mensaje en el chat.
class MessageBubble extends StatelessWidget {
  const MessageBubble({super.key, required this.message});

  final Message message;

  /// Construye el widget [MessageBubble].
  @override
  Widget build(BuildContext context) {
    DateTime now = message.date;
    String time = DateFormat('HH:mm').format(now);
    return Align(
      alignment: message.owner ? Alignment.centerRight : Alignment.centerLeft,

      child: Container(
        padding: EdgeInsets.all(20),
        margin: EdgeInsets.symmetric(horizontal: 40, vertical: 20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(23),
          color: message.owner ? const Color(0xFFE7FFDB) : Colors.white,
        ),
        child: Column(
          children: [
            Text(message.text),
            Text(
              time.toString(),
              style: TextStyle(
                fontSize: 9,
              ),
              textAlign: TextAlign.left,),
            ]
        ),
      ),
    );
  }
}
