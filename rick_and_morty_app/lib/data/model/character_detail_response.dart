class CharacterDetailResponse {
  final int id;
  final String name;
  final String img;
  final String status;
  final String species;
  final String gender;
  final String origin;

  CharacterDetailResponse({required this.id, required this.name, required this.img, required this.status, required this.species, required this.gender, required this.origin});
  
  factory CharacterDetailResponse.fromJson(Map<String, dynamic> json){
    return CharacterDetailResponse(
      id: json["id"],
      name: json["name"],
      img: json["image"], 
      status: json["status"], 
      species: json["species"], 
      gender: json["gender"], 
      origin: json["origin"]["name"]
    );
  }
}