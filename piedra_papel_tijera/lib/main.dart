import 'package:flutter/material.dart';
import 'package:piedra_papel_tijera/screens/main_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Piedra Papel o Tijera",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color.fromARGB(255, 24, 26, 30),
        appBarTheme: AppBarTheme(
          backgroundColor: const Color.fromARGB(255, 24, 26, 30),
          foregroundColor: const Color.fromARGB(255, 173, 201, 224),
          elevation: 2,
        )
      ),
      initialRoute: "/",
      routes: {
        "/":(context)=>const MainScreen()
      },
    );
  }
} 