import 'package:rick_and_morty_app/data/model/character_detail_response.dart';

class CharacterResponse {

  final List<CharacterDetailResponse> result;

  CharacterResponse({required this.result});

  factory CharacterResponse.fromJson(Map<String, dynamic> json){

    var list = json["results"] as List;
    List<CharacterDetailResponse> characterList = 
      list.map((character)=>CharacterDetailResponse.fromJson(character)).toList();
    return CharacterResponse(result: characterList);
  }
}