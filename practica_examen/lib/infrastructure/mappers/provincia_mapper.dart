import 'package:practica_examen/domain/entities/provincia.dart';

class ProvinciaeMapper {
  // Método estático que recibe un JSON y devuelve una instancia de Comarca
  static Provincia fromJson(Map<String, dynamic> json) {
    return Provincia(nombre: json["provincia"], imagen: json["img"] ?? "");
  }
}
