import 'package:comarcas_gui/domain/entities/comarca_simple.dart';

class ComarcaSimpleMapper {
  // Método estático que recibe un JSON y devuelve una instancia de ComarcaSimple
  static ComarcaSimple fromJson(Map<String, dynamic> json) {
    return ComarcaSimple(comarca: json["nombre"], img: json["img"]);
  }
}
