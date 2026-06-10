import 'package:practica_examen/repo_singleton.dart';
import 'package:practica_examen/domain/entities/provincia.dart';
import 'package:flutter/material.dart';

class ProvinciasScreen extends StatelessWidget {
  ProvinciasScreen({super.key});

  // Acceso al repositorio a través del Singleton
  // Obtenemos con él un Future con la lista de provincias
  final Future<List<Provincia>?> _listaProvinciasFuture = RepoSingleton().repo
      .obtenerProvincias();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Provincias')),
      body: FutureBuilder<List<Provincia>?>(
        future: _listaProvinciasFuture, // Future del que dependemos
        builder: (context, asyncSnapshot) {
          // Cuando el Future se complete, tendremos el resultad en el snapshot
          // Segun lo que este contenga, dibujaremos unos widgets u otros

          // Barra de progreso circular mientras se está cargando
          if (asyncSnapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          // Si el snapshot contiene algun error lo mostramos
          if (asyncSnapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  "Se ha producido un error: ${asyncSnapshot.error}",
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }

          // Si llegamos aquí, miramos si el snapshot contiene datos.
          // (Si no tiene generamos una lista vacía)
          final lista = asyncSnapshot.data ?? const <Provincia>[];

          // Si la lista de provincias está vacía (el snapshot no contiene
          // datos) lo indicamos
          if (lista.isEmpty) {
            return const Center(child: Text("No se han encontrado provincias"));
          }

          // Si contiene datos, generamos las tarjetas
          return Padding(
            // Padding para dejar un margen
            padding: const EdgeInsets.all(16),
            child: ListView.builder(
              // Generamos la lista de widgets proporcionandole la lista de
              // provincias
              itemCount: lista.length,
              itemBuilder: (context, i) {
                final p = lista[i];
                return ProvinciaCard(nombre: p.nombre, img: p.imagen ?? '');
              },
            ),
          );
        },
      ),
    );
  }
}

// Widget para representar la tarjeta (Card) con la provincia
// Podríamos definirla en un fichero a parte, dentro de la carpeta
// presentation/widgets
class ProvinciaCard extends StatelessWidget {
  final String nombre;
  final String img;
  const ProvinciaCard({super.key, required this.nombre, required this.img});

  @override
  Widget build(BuildContext context) {
    return Card(
      // Pequeña elevación para el efecto de profundidad
      elevation: 4,
      // Con shape le damos forma, en este caso, hacemos los bordes redondos
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(
          16,
        ), // definimo el radio para los bordes
      ),
      clipBehavior:
          Clip.antiAlias, // Con esto evitamos que las imágenes se salgan
      child: Container(
        height: 150, // Hacemos un contenedor de altura fija
        padding: const EdgeInsets.all(16),
        // Añadimos la imagen dentro de la propiedad decoration de la tarjeta
        decoration: BoxDecoration(
          // Añadimos un color de fondo desdel tema si no hay imagen
          color: Theme.of(context).disabledColor,
          // Añadimos la imagen para que ocupe todo el espacio
          image: DecorationImage(image: NetworkImage(img), fit: BoxFit.cover),
        ),
        child: Align(
          // Texto en la parte inferior izquierda
          alignment: Alignment.bottomLeft,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              nombre,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white, // Color de texto
                fontFamily: 'Roboto', // Tipografía
                // Sombra para el text
                shadows: const [
                  Shadow(
                    blurRadius: 6.0,
                    color: Colors.black45,
                    offset: Offset(2.0, 2.0),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
