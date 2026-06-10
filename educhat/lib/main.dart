import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:educhat/viewmodels/chat_view_model.dart';
import 'package:educhat/screens/pantalla_chat.dart';
import 'package:educhat/screens/pantalla_informes.dart';
import 'package:educhat/screens/pantalla_ayuda.dart';

// RA1: Arquitectura de la App (MVVM Setup)
void main() {
  runApp(
    // Inyectando el ViewModel en el nivel superior
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ChatViewModel()),
      ],
      child: const EduChatApp(),
    ),
  );
}

class EduChatApp extends StatelessWidget {
  const EduChatApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EduChat',
      debugShowCheckedModeBanner: false,
      // RA4: Accessibilidad - Tema de contraste alto
      theme: ThemeData(
        primarySwatch: Colors.teal,
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFEFEAE2),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF008069),
          foregroundColor: Colors.white,
          elevation: 0,
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const PantallaChat(), // Direct to chat for demo
        '/informes': (context) => const PantallaInformes(),
        '/ayuda': (context) => const PantallaAyuda(),
      },
    );
  }
}
