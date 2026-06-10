import 'package:comarcas_gui/repo_singleton.dart';
import 'package:comarcas_gui/domain/entities/comarca.dart';
import 'package:flutter/material.dart';

class InfoComarcaGeneral extends StatelessWidget {
  InfoComarcaGeneral({super.key});
  //TO-DO
  // Acceso al repositorio a través del Singleton
  // Obtenemos con él un Future con la comarca (hay que especificar
  // explícitamente!)
  // Cuidado que ahora el Future no se resuelve en una lista, sino en una
  // comarca

  @override
  Widget build(BuildContext context) {
    // TO-DO:
    // Crear los diferentes widgets para mostrar la información sobre la comarca
    return Placeholder();
  }
}
