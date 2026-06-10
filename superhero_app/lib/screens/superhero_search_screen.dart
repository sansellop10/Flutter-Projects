import 'package:flutter/material.dart';
import 'package:superhero_app/data/model/superhero_detail_response.dart';
import 'package:superhero_app/data/model/superhero_response.dart';
import 'package:superhero_app/data/repository.dart';

class SuperheroSearchScreen extends StatefulWidget {
  const SuperheroSearchScreen({super.key});

  @override
  State<SuperheroSearchScreen> createState() => _SuperheroSearchScreenState();
}

class _SuperheroSearchScreenState extends State<SuperheroSearchScreen> {
  final TextEditingController _controlador = TextEditingController();
  Future<SuperheroResponse?>? _superheroInfo;
  Repository repository = Repository();

  void _bringSuperheroInfo() {
    setState(() {
      _superheroInfo = repository.fetchSuperheroInfo(_controlador.text);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Superhero Search")),
      body: Padding(
        padding: EdgeInsetsGeometry.all(20),
        child: Column(
          children: [
            Padding(
              padding: EdgeInsetsGeometry.all(10),
              child: TextField(
                controller: _controlador,
                decoration: InputDecoration(
                  hintText: "Busca un superheroe",
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(),
                ),
                onChanged: (value) {
                  _bringSuperheroInfo();
                },
              ),
            ),
            Divider(),
            FutureBuilder(
              future: _superheroInfo,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return CircularProgressIndicator();
                } else if (snapshot.hasError) {
                  return Text("Error: ${snapshot.error}");
                } else if (snapshot.hasData) {
                  var superheroList = snapshot.data?.result;

                  return Expanded(
                    child:
                      ListView.builder(
                        itemCount: superheroList?.length, 
                        itemBuilder: (context, index) {
                          if(superheroList != null){
                            return itemSuperhero(superheroList[index]);
                          }
                          return null;
                        }
                      ),
                  );
                } else {
                  return Text("No hay resultados");
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  Column itemSuperhero(SuperheroDetailResponse item) {
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Image.network(
            item.url,
            errorBuilder: (context, error, stackTrace) {
              // Esta imagen se muestra si falla la URL
              return Image.asset(
                'lib/assets/image.png',
                width: 100,
                height: 100,
                fit: BoxFit.cover,
              );
            },
          ),
        ),
        Text(
          item.name,
          style: TextStyle(fontSize: 28),
        )
      ],
    );
  }
}
