import 'package:flutter/material.dart';
import 'package:lista_comarcas/screen/provincias_screen.dart';

void main() {
  runApp(const ProvinciasApp());
}

class ProvinciasApp extends StatelessWidget {
  const ProvinciasApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Aplicacion de Provincias",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        //primarySwatch: Colors.brown,
        useMaterial3: true,
        scaffoldBackgroundColor:const Color.fromARGB(255, 155, 171, 184),
        appBarTheme: const AppBarTheme(
          backgroundColor:  Color.fromARGB(255, 27, 27, 29),
          foregroundColor: Color.fromARGB(237, 203, 195, 195),
          elevation: 5,
        ), 
      ),
      initialRoute: "/",
      routes: {
        "/":(context)=>const ProvinciasScreen(),
      },
    );
  }
}
