// Part d'infrastructura del repositori
// Implementa les funcionalitats de la classe abstracta ComarquesRepository
// Cal notar que a Dart no existeixen intefaces com a tal, però totes les
// classes poden actuar com a interfaces.
// La forma de definir una interface és declarant una classe abstracta
// i implementant els mètodes d'aquesta.

import 'package:practica_examen/domain/entities/comarca.dart';
import 'package:practica_examen/domain/entities/comarca_simple.dart';
import 'package:practica_examen/domain/entities/provincia.dart';
import 'package:practica_examen/domain/repositories/comarcas_repositorio.dart';
import 'package:practica_examen/infrastructure/data_sources/comarcas_api.dart';
import 'package:practica_examen/infrastructure/mappers/comarca_mapper.dart';
import 'package:practica_examen/infrastructure/mappers/comarca_simple_mapper.dart';
import 'package:practica_examen/infrastructure/mappers/provincia_mapper.dart';
import 'package:flutter/widgets.dart';

class ComarcasRepositoryImpl implements ComarcasRepository {
  // Referencia a la API remota
  final ComarcasApi remote;
  // La API se inicializa en el constructor
  ComarcasRepositoryImpl(this.remote);

  // Obtiene una lista de Comarcas (pertenecientes a la provincia)
  @override
  Future<List<ComarcaSimple>> getComarcas(String provincia) async {
    try {
      // Ponemos el await para esperarnos a obtener la respuesta
      final jsonComarcas = await remote.getComarcas(provincia);
      return jsonComarcas
          .map((comarcaJSON) => ComarcaSimpleMapper.fromJson(comarcaJSON))
          .toList();
    } catch (e) {
      print("\x1B[31mError al recuperar las comarcas: $e\x1B[0m");
      return [];
    }
  }

  // Obtiene información sobre una comarca concreta
  @override
  Future<Comarca?> infoComarca(String comarca) async {
    try {
      final jsonComarca = await remote.infoComarca(comarca);
      // No hace falta hacer un map porque no es una lista!
      return ComarcaMapper.fromJson(jsonComarca);
    } catch (e) {
      print(
        "\x1B[31mError al recuperar la información de la comarca: $e\x1B[0m",
      );
      return null;
    }
  }

  // Obtiene la lista de provincias
  @override
  Future<List<Provincia>> obtenerProvincias() async {
    try {
      debugPrint("************");
      final jsonProvincias = await remote.obtenerProvincias();
      debugPrint(jsonProvincias.toString());
      return jsonProvincias
          .map((provinciaJSON) => ProvinciaeMapper.fromJson(provinciaJSON))
          .toList();
    } catch (e) {
      debugPrint("\x1B[31mError al recuperar las provincias: $e\x1B[0m");
      return [];
    }
  }
}
