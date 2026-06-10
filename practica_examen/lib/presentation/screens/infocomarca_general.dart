import 'package:flutter/material.dart';
import 'package:practica_examen/repo_singleton.dart';
import 'package:practica_examen/domain/entities/comarca.dart';

class InfoComarcaGeneral extends StatelessWidget {

  final String nombreComarca;

  const InfoComarcaGeneral({
    super.key,
    required this.nombreComarca,
  });

  @override
  Widget build(BuildContext context) {

    final Future<Comarca?> comarcaFuture =
        RepoSingleton().repo.infoComarca(nombreComarca);

    return Scaffold(
      appBar: AppBar(
        title: Text(nombreComarca),
      ),
      body: FutureBuilder<Comarca?>(
        future: comarcaFuture,
        builder: (context, snapshot) {

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Text('Error: ${snapshot.error}'),
            );
          }

          if (!snapshot.hasData || snapshot.data == null) {
            return const Center(
              child: Text('No se encontró información de la comarca'),
            );
          }

          final comarca = snapshot.data!;

          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                if (comarca.img != null)
                  Image.network(
                    comarca.img!,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),

                const SizedBox(height: 16),

                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    comarca.comarca,
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                ),

                if (comarca.capital != null)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text('Capital: ${comarca.capital}'),
                  ),

                if (comarca.poblacion != null)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text('Población: ${comarca.poblacion}'),
                  ),

                if (comarca.desc != null)
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(
                      comarca.desc!,
                      textAlign: TextAlign.justify,
                    ),
                  ),

                if (comarca.latitud != null &&
                    comarca.longitud != null)
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(
                      'Coordenadas: (${comarca.latitud}, ${comarca.longitud})',
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}

