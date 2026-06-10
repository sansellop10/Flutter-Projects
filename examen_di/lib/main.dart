import 'package:flutter/material.dart';

// Función principal que arranca la aplicación.
void main() {
  runApp(const MyApp());
}

// Widget principal de la app, que configura MaterialApp.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Currículum Simple',

      // Definimos el tema visual de la aplicación.
      theme: ThemeData(
        useMaterial3: true,
        // Genera una paleta de colores basada en un color semilla.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),

      // Página principal de la aplicación.
      home: const CurriculumPage(),

      // Oculta el banner de "debug" en la esquina superior derecha.
      debugShowCheckedModeBanner: false,
    );
  }
}

// Página principal que contiene el contenido del currículum.
class CurriculumPage extends StatelessWidget {
  const CurriculumPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF4F3FB),
      // AppBar (barra superior) con título centrado.
      appBar: AppBar(
        backgroundColor: (const Color.fromARGB(255, 179, 217, 226)),
        title: const Text(
          'Currículum de Santi Selva',
          style: TextStyle(
            color: Color.fromARGB(255, 36, 50, 132),
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),

      // Cuerpo de la pantalla que se puede desplazar verticalmente.
      body: SingleChildScrollView(
        // Espaciado general alrededor del contenido.
        padding: const EdgeInsets.all(16),
        child: Column(
          // Alinea todos los elementos a la izquierda.
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /*const SizedBox(height: 8), // Espaciado entre secciones
            const CircleAvatar(radius: 40, backgroundImage: AssetImage('images/profile.png'),),
            const SizedBox(height: 8), // Espaciado entre secciones
            const Text('Nombre: Fulanito de Tal'),
            const Text('Email: fulanito.detal@example.com'),
            const Text('Teléfono: +34 654 321 098'),
            const Text('Ciudad: Valencia, España'),*/
            Container(
              child: Column(
                //mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircleAvatar(
                    radius: 40,
                    backgroundImage: AssetImage("assets/imagenes/profile.png"),
                  ),

                  Text(
                    'Santiago Selva López',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    'Desarrollador Flutter',
                    style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                  ),
                  SizedBox(height: 8),
                  Container(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.email,
                              size: 16,
                              color: Colors.grey[700],
                            ),
                            SizedBox(width: 6),
                            Text('santi.selva@example.com'),
                          ],
                        ),
                        SizedBox(width: 8),
                        Row(
                          children: [
                            Icon(Icons.phone, size: 20),
                            SizedBox(width: 8),
                            Text('+34 654 321 098'),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24), // Separación entre bloques

            Container(
              margin: EdgeInsets.symmetric(vertical: 12),
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 4,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                //mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.work, color: Colors.indigo),
                      SizedBox(width: 8),
                      Text(
                        'Experiencia Laboral',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),

                  Divider(thickness: 1, height: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    //mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        "Desarrollador Flutter",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        "Empresa XYZ -- 2022 - Actualidad",
                        style: TextStyle(
                          fontSize: 10,
                        ),
                        ),
                    ],
                  ),
                  SizedBox(height: 8),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    //crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text('• Implementación de interfaces responsivas.'),
                      Text('• Integración con APIs REST y Firebase.'),
                      Text('• Integración con APIs REST y Firebase.'),
                    ],
                  ),
                  SizedBox(height: 8),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    //crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        "Tecnico Informático",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                        ),
                      Text(
                        "Empresa ABC -- 2020 - 2022",
                        style: TextStyle(
                          fontSize: 10,
                        ),
                        ),
                    ],
                  ),
                  SizedBox(height: 8),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    //crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text('• Soporte técnico y mantenimiento de equipos.'),
                      Text(
                        '• Configuración de redes y sistemas Windows/Linux.',
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 8),
            Container(
              margin: EdgeInsets.symmetric(vertical: 12),
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 4,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.cast_for_education_outlined,
                        color: Colors.indigo,
                      ),
                      SizedBox(width: 8),
                      Text(
                        'Educacion',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),

                  Divider(thickness: 1, height: 16),
                  Column(
                    //crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'Grado Superior en Desarrollo de Aplicaciones Multiplataforma',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  SizedBox(height: 8),
                  Column(
                    //crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text('IES Serra Perenxisa -- 2018 - 2020'),
                    ],
                  ),
                ],
              ),
            ),

            
    
          ],
        ),
      ),
    );
  }
}
