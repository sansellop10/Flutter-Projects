import 'package:lista_comarcas/models/comarca.dart';
import 'package:lista_comarcas/models/provincia.dart';


final provincias = [
  Provincia(nombre: 'Castellon', img: null),
  Provincia(nombre: 'Valencia', img: null),
  Provincia(nombre: 'Alicante', img: null),
];

final Map<String, List<Comarca>> comarcasPorProvincia = {
  'Castellon': [
    Comarca(
        nombre: 'Castellon de la plana',
        capital: 'Castellon',
        poblacion: 300000,
        descripcion: 'Comarca donde se encuentra Castellon capital.'),
  ],
  'Valencia': [
    Comarca(
        nombre: 'Horta Nord',
        capital: 'Puçol',
        poblacion: 100000,
        descripcion: 'Zona agrícola al norte de Valencia.'),
    Comarca(
        nombre: 'Horta Sud',
        capital: 'Albal',
        poblacion: 90000,
        descripcion: 'Zona agrícola al sur de Valencia.'),
  ],
  'Alicante': [
    Comarca(
        nombre: 'Alacantí',
        capital: 'Alicante',
        poblacion: 300000,
        descripcion: 'Comarca donde se encuentra Alicante capital.'),
  ],
};
