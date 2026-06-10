// Esta clase es la que interactúa con la API para obtener la información
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

class ComarcasApi {
  // Esta es la URL base, que se proporcionará en el momento de la
  // instanciación.
  String baseURL;

  // Constructor
  ComarcasApi(this.baseURL);

  // Obtiene una lista de JSON con el resultado de la API
  Future<List<dynamic>> getComarcas(String provincia) async {
    String url = "$baseURL/comarquesAmbImatge/$provincia";

    http.Response data = await http.get(Uri.parse(url));
    if (data.statusCode == HttpStatus.ok) {
      String body = utf8.decode(data.bodyBytes);
      final bodyJSON = jsonDecode(body) as List;

      return bodyJSON;
    } else {
      return [];
    }
  }

  // Obtiene información sobre una comarca concreta
  Future<Map<String, dynamic>> infoComarca(String comarca) async {
    String url = "$baseURL/infoComarca/$comarca";

    http.Response data = await http.get(Uri.parse(url));
    if (data.statusCode == HttpStatus.ok) {
      String body = utf8.decode(data.bodyBytes);
      final bodyJSON = jsonDecode(body);

      return bodyJSON;
    } else {
      return {};
    }
  }

  // Obtiene la lista de provincias
  Future<List<dynamic>> obtenerProvincias() async {
    String url = baseURL;

    http.Response data = await http.get(Uri.parse(url));
    if (data.statusCode == HttpStatus.ok) {
      String body = utf8.decode(data.bodyBytes);
      final bodyJSON = jsonDecode(body) as List;

      return bodyJSON;
    } else {
      return [];
    }
  }
}
