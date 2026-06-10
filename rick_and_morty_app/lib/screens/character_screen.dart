import 'package:flutter/material.dart';
import 'package:rick_and_morty_app/data/model/character_detail_response.dart';

class CharacterScreen extends StatelessWidget {
  final CharacterDetailResponse character;
  const CharacterScreen({super.key, required this.character});  

  @override
  Widget build(BuildContext context) {
    var species = character.species == "Human" ? "Humano" : character.species;
    var gender = character.gender == "Male" ? "Masculino" : "Femenino";
    var status = character.status == "Alive" ? "Vivo" : "Muerto";

    return Scaffold(
      appBar: AppBar(title: Text(character.name)),
      body: Padding(
        padding: EdgeInsetsGeometry.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(character.img, height: 300),
            ),
            Text(character.name, style: TextStyle(fontSize: 40)),
            Text(
              "Especie: $species",
              style: TextStyle(fontSize: 30),
            ),
            Text("Genero: $gender", style: TextStyle(fontSize: 30)),
            Text("Estado: $status", style: TextStyle(fontSize: 30)),
            Text("Origen: ${character.origin}", style: TextStyle(fontSize: 30)),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed:(){Navigator.pop(context);},
        child: Icon(Icons.arrow_back_ios_new),
        ),
    );
  }
}
