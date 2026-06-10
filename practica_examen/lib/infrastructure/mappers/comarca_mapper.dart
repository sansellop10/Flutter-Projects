import 'package:practica_examen/domain/entities/comarca.dart';

class ComarcaMapper {
  // Método estático que recibe un JSON y devuelve una instancia de Comarca
  static Comarca fromJson(Map<String, dynamic> json) {
    return Comarca(
      comarca: json["comarca"],
      capital: json["capital"],
      //poblacio: int.parse(json["poblacio"].replaceAll(".", "")),
      poblacion: json["poblacion"],
      img: json["img"],
      desc: json["desc"],
      latitud: json["latitud"] ?? 0.0,
      longitud: json["longitud"] ?? 0.0,
    );
  }
}
