import 'package:flutter/material.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:educhat/models/mensaje.dart';

// RA1: Patrón de Arquitectura (ViewModel)
// Maneja toda la lógica: Reconocimiento de voz, gestión de lista de mensajes, formato.
class ChatViewModel extends ChangeNotifier {
  // Estado
  final List<Mensaje> _mensajes = [];
  bool _escuchando = false;
  final stt.SpeechToText _speech = stt.SpeechToText();

  // Expone Estado (Getters)
  List<Mensaje> get mensajes => _mensajes;
  bool get escuchando => _escuchando;
  String? _ultimasPalabrasReconocidas;
  String? get ultimasPalabrasReconocidas => _ultimasPalabrasReconocidas;

  ChatViewModel() {
    // Inicializar con datos de prueba
    _mensajes.add(Mensaje(
      id: '1',
      texto: 'Bienvenido a EduChat (MVVM Version)! Intenta el botón de voz.',
      soyYo: false,
      timestamp: DateTime.now(),
    ));
  }

  // Acción: Enviar Mensaje
  void enviarMensaje(String texto) {
    if (texto.trim().isEmpty) return;

    _mensajes.add(Mensaje(
      id: DateTime.now().toString(),
      texto: texto,
      soyYo: true,
      timestamp: DateTime.now(),
      tipo: 'texto',
    ));

    // Simular Auto-Respuesta
    Future.delayed(const Duration(seconds: 1), () {
      _mensajes.add(Mensaje(
        id: DateTime.now().toString(),
        texto: "He recibido: $texto",
        soyYo: false,
        timestamp: DateTime.now(),
      ));
      notifyListeners();
    });

    notifyListeners();
  }

  // Acción: Activar/Desactivar Voz (RA2)
  Future<void> toggleListening() async {
    if (!_escuchando) {
      bool disponible = await _speech.initialize();
      if (disponible) {
        _escuchando = true;
        notifyListeners();

        _speech.listen(
          onResult: (val) {
            _ultimasPalabrasReconocidas = val.recognizedWords;
            // Notificar listeners para actualizar el campo de texto de la UI si es necesario
            notifyListeners();
          },
        );
      }
    } else {
      _escuchando = false;
      _speech.stop();
      notifyListeners();
    }
  }
}
