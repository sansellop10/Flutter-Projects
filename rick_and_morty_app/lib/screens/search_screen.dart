import 'package:flutter/material.dart';
import 'package:rick_and_morty_app/data/model/character_detail_response.dart';
import 'package:rick_and_morty_app/data/model/character_response.dart';
import 'package:rick_and_morty_app/data/repository.dart';
import 'package:rick_and_morty_app/screens/character_screen.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Personajes de Rick y Morty")),
      body: SearchWidget(),
    );
  }
}

class SearchWidget extends StatefulWidget {
  const SearchWidget({super.key});

  @override
  State<SearchWidget> createState() => _SearchWidgetState();
}

class _SearchWidgetState extends State<SearchWidget> {
  final TextEditingController _controller = TextEditingController();
  Future<CharacterResponse?>? _characterInfo;
  Repository respo = Repository();

  void _findCharacter() {
    setState(() {
      _characterInfo = respo.fetchCharacterInfo(_controller.text);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.all(20),
      child: Column(
        children: [
          TextField(
            controller: _controller,
            decoration: InputDecoration(
              hintText: "Personaje de Rick & Morty",
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(),
            ),
            onChanged: (value) {
              _findCharacter();
            },
          ),
          Divider(),
          FutureBuilder(
            future: _characterInfo,
            builder: (context, snapshot) {
              if(_characterInfo == null || _controller.text == ""){
                return Padding(
                  padding: EdgeInsetsGeometry.only(top: 50),
                  child: Column(
                    children: [
                      Text(
                        "Busca un personaje de Rick y Morty",
                        style: TextStyle(fontSize: 40),
                      ),
                      SizedBox(height: 20,),
                      LinearProgressIndicator()
                    ],
                  ),
                );
                
              }else if (snapshot.connectionState == ConnectionState.waiting) {
                return CircularProgressIndicator();
              } else if (snapshot.hasError) {
                return Image.asset("lib/assets/error.png", height: 300);
              } else if (snapshot.hasData) {
                var characterList = snapshot.data?.result;
                return Expanded(
                  child: ListView.builder(
                    itemCount: characterList?.length,
                    itemBuilder: (context, index) {
                      if (characterList != null) {
                        return itemCharacter(characterList[index]);
                      }
                      return null;
                    },
                  ),
                );
              } else {
                return Padding(
                  padding: EdgeInsetsGeometry.only(top: 50),
                  child: Text(
                    "No hay resultados",
                    style: TextStyle(fontSize: 40),
                  ),
                );
              }
            },
          ),
        ],
      ),
    );
  }

  Column itemCharacter(CharacterDetailResponse item) {
    return Column(
      children: [
        GestureDetector(
          onTap: () {
            Navigator.push(context, MaterialPageRoute(builder: (_)=>CharacterScreen(character: item)));
          },
          child: SizedBox(
            width: 1000,
            child: Card(
              elevation: 8, // sombra
              color: Colors.white, // color fondo
              margin: EdgeInsets.all(12), // espacio externo
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16), // bordes redondeados
              ),
              child: Padding(
                padding: EdgeInsetsGeometry.all(20),
                child: 
                  Column(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Image.network(item.img),
                      ),
                      Text(item.name, style: TextStyle(fontSize: 40)),
                    ],
                  ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
