import 'package:flutter/material.dart';
import 'package:examen_educhat/screens/login_screen.dart';
import 'package:provider/provider.dart';
import 'viewmodels/chat_view_model.dart';

///Main de la aplicación
void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => ChatViewModel(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  /// Widget raíz de la aplicación
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'App de Contactos',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFEFEAE2),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color.fromARGB(255, 54, 54, 54),
          foregroundColor: Color.fromARGB(255, 200, 16, 47),
          elevation: 0,
        ),),
      home: const LoginScreen(), // Aquí llamas a tu pantalla
    );
  }
}