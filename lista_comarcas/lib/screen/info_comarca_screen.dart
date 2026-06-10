import 'package:flutter/material.dart';
import 'package:lista_comarcas/models/comarca.dart';

class InfoComarcaScreen extends StatefulWidget {
  final Comarca comarca;
  
  const InfoComarcaScreen({
    super.key,
    required this.comarca
  });

  @override
  State<InfoComarcaScreen> createState() => _InfoComarcaScreenState();
}

class _InfoComarcaScreenState extends State<InfoComarcaScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Comarca de ${widget.comarca.nombre}"),
      ),
      
      body: Padding(
        padding: EdgeInsetsGeometry.only(left: 100, right: 50),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Nombre: ${widget.comarca.nombre}"),
            Text("Capital: ${widget.comarca.capital}"),
            Text("Poblacion: ${widget.comarca.poblacion}"),
            Text("Descripcion: ${widget.comarca.descripcion}"),
          ],
        ), 
      ),

    );
  }
}