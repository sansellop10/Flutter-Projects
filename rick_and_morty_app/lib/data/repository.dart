import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:rick_and_morty_app/data/model/character_response.dart';

class Repository {
  Future<CharacterResponse?> fetchCharacterInfo(String name) async {
    final uri = Uri.https("rickandmortyapi.com", "/api/character", {
      "name": name,
    });

    final response = await http.get(uri);
    if (response.statusCode == 200) {
      var decodeJson = jsonDecode(response.body);
      CharacterResponse characterResponse = CharacterResponse.fromJson(
        decodeJson,
      );

      return characterResponse;
    } else {
      return null;
    }
  }
}
