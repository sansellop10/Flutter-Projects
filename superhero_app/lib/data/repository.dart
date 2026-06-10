import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:superhero_app/data/model/superhero_response.dart';

class Repository {

  Future<SuperheroResponse?> fetchSuperheroInfo(String name) async{
    final response = await http.get(Uri.parse(
      "https://www.superheroapi.com/api.php/5f3ad5697d1b834c565e3c8b895f9a29/search/$name"
    ));

    if (response.statusCode == 200) {
      var decodeJson = jsonDecode(response.body);
      SuperheroResponse superheroResponse = SuperheroResponse.fromJson(decodeJson);
      return superheroResponse;
    }else{
      return null;
    }
  }
}
