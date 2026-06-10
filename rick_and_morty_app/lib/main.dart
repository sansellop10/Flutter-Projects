import 'package:flutter/material.dart';
import 'package:rick_and_morty_app/screens/search_screen.dart';

void main() {
  runApp(const RickAndMortyApp());
}

class RickAndMortyApp extends StatelessWidget {
  const RickAndMortyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Rick and Morty App",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color.fromARGB(255, 225, 223, 214),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color.fromARGB(255, 17, 8, 27),
          foregroundColor: Color.fromARGB(255, 168, 168, 168),
          elevation: 0,
        ),
      ),
      initialRoute: "/",
      routes: {
        "/":(context)=>const SearchScreen(),
      },
    );
  }
}

