import 'package:flutter/material.dart';
import 'package:examen_educhat/models/contact.dart';
import 'package:examen_educhat/screens/help_screen.dart';
import 'package:examen_educhat/screens/information_screen.dart';
import 'package:examen_educhat/widgets/message_bubble.dart';
import 'package:examen_educhat/viewmodels/chat_view_model.dart';
import 'package:examen_educhat/widgets/circle_button.dart';
import 'package:provider/provider.dart';


///Pantalla [ChatScreen] que representa la pantalla de chat con un contacto específico.
class ChatScreen extends StatefulWidget {
  ///Atributo [contact] que representa el contacto con el que se está chateando.
  final Contact contact;
  const ChatScreen({super.key, required this.contact});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}
/// Estado asociado a la pantalla de chat.
class _ChatScreenState extends State<ChatScreen> {
  int messageChat = 0;
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    
    final viewModel = Provider.of<ChatViewModel>(context);
  
    /// Actualiza el texto del controlador si hay nuevas palabras reconocidas por voz.
    if (viewModel.lastWords != null &&
        viewModel.lastWords != _controller.text &&
        viewModel.listening) {
      _controller.text = viewModel.lastWords!;
 
      _controller.selection = TextSelection.fromPosition(
          TextPosition(offset: _controller.text.length));
    }
    ///Esqueleto de la pantalla de chat.
    return Scaffold(
      ///Barra de navegación superior.
      appBar: AppBar(
        
        title: Text("${widget.contact.name} (En linea)"),
        actions:[
          ///Botón para navegar a la pantalla de información.
          Tooltip(
            message: "Estadisticas de uso",
            child: CircleButton(
              icon: Icons.bar_chart, onPressed: (){
                Navigator.push(
                  context, 
                  MaterialPageRoute(
                    builder: (_) => InformationScreen(viewModel: viewModel, contact:widget.contact)
                  )
                );
              }
            ),
          ),
          ///Botón para navegar a la pantalla de ayuda.
          Tooltip(
            message:"Ayuda e informacion",
            child: CircleButton(
            icon: Icons.help_outline,
            onPressed: (){
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>HelpScreen()
                )
              );
            }
          ),
          )
        ]
      ),
      body: Column(
        children: [
          Expanded(child: ListView.builder(
            itemCount: widget.contact.messages.length,
            itemBuilder: (context, index){
              
              var message = widget.contact.messages[index];
              return MessageBubble(message: message);
              
            }
          )),
          
          _chatArea(viewModel),
        ],
      ),
    );
  }

  ///Área de chat que incluye el campo de texto y los botones de enviar y hablar.
  Widget _chatArea(ChatViewModel viewModel) {
    return Container(
      padding: const EdgeInsets.all(20),
      color: Colors.white,
      child: Row(
        children: [
          Expanded(
            ///Campo de texto para escribir mensajes.
            child: TextField(
              controller: _controller,
              decoration: InputDecoration(
                hintText: viewModel.listening
                ?"Escuchando..."
                :"Escribe un mensaje:",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25),
                  borderSide: BorderSide(
                    color: const Color(0xFF008069),
                    width: 2
                  ), // borde al enfocar
                ),
              ),
            ),
          ), 
          SizedBox(width: 8,),
          //Botón para activar/desactivar el reconocimiento de voz.
          Tooltip(
            message: "Hablar",
            child: CircleButton(
              icon: viewModel.listening ? Icons.mic_off : Icons.mic,
              backgroundColor: viewModel.listening ? Colors.red : Color(0xFF008069),
              onPressed:(){
                viewModel.toggleListening();
              }
            ),
          ),
          SizedBox(width: 8,),
          ///Botón para enviar el mensaje escrito.
          Tooltip(
            message:"Enviar mensaje",
            child: CircleButton(
              icon: Icons.send,
              onPressed:(){
                viewModel.sendMessage(_controller.text, widget.contact);
                _controller.clear();
              },
            ),
          ),
        ],
      ),
    );
  }
}


