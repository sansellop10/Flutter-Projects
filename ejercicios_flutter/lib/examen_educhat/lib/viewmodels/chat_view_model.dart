import 'package:flutter/material.dart';
import 'package:examen_educhat/models/message.dart';
import 'package:examen_educhat/models/contact.dart';
import 'dart:math';
import 'package:speech_to_text/speech_to_text.dart' as stt;


/// Clase [ChatViewModel] que maneja la lógica del chat, incluyendo el envío de mensajes y el reconocimiento de voz.
class ChatViewModel extends ChangeNotifier{
  ///Atributo [random] para generar respuestas aleatorias.
  ///Atributo [totalMessageSend] para contar el total de mensajes enviados.
  ///Atributo [_listening] para indicar si el reconocimiento de voz está activo.
  ///Atributo [_speech] para manejar el reconocimiento de voz.
  final Random random = Random();
  int totalMessageSend = 0;
  bool _listening = false;
  final stt.SpeechToText _speech = stt.SpeechToText();

  bool get listening => _listening;
  String? _lastWords;
  String? get lastWords => _lastWords;

  /// Método privado [_generateMessageRandom] que genera una respuesta aleatoria basada en el mensaje recibido.
  String _generateMessageRandom(String text){
    int messageType = random.nextInt(4);

    return switch (messageType) {
      0 => "He recivido: $text",
      1 => "Me has enviado: $text",
      2 => "Gracias por enviarme: $text",
      _ => "Tu mensaje: $text",
      
    };
  }
  /// Método [sendMessage] que envía un mensaje y genera una respuesta automática.
  void sendMessage(String text, Contact contact){
    if(text.trim().isEmpty) return;
    ///Guardar el mensaje enviado por el usuario.
    contact.messages.add(
      Message(text: text, owner: true, date: DateTime.now()),
    );
    
    contact.totalOwnMessages++;
    totalMessageSend++;
    ///Generar una respuesta automática después de un retraso.
    Future.delayed(Duration(seconds: 1), (){
      contact.messages.add(
        Message(text: _generateMessageRandom(text), owner: false, date: DateTime.now()),
      );
      notifyListeners();
    });
    notifyListeners();
  }

  /// Método [toggleListening] que inicia o detiene el reconocimiento de voz.
  Future<void> toggleListening() async {
    if (!_listening) {
      bool disponible = await _speech.initialize();
      if (disponible) {
        _listening = true;
        notifyListeners();

        _speech.listen(
          onResult: (val) {
            _lastWords = val.recognizedWords;
            notifyListeners();
          },
        );
      }
    } else {
      _listening = false;
      _speech.stop();
      notifyListeners();
    }
  }
}