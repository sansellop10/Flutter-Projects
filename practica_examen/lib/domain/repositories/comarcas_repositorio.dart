import 'package:practica_examen/domain/entities/comarca.dart';
import 'package:practica_examen/domain/entities/comarca_simple.dart';
import 'package:practica_examen/domain/entities/provincia.dart';

// Class de repositorio: Esta es la parte en la que la aplicación accede
// para consultar los datos.

// Generalmente, el repositorio se divide en dos partes:
//  * Una en la capa de dominio (esta), que define una clase abstracta
//    que describe el comportamiento (los métodos), y
//  * Otra en la capa de infraestructura, que será donde hacemos la 
//    implementación de esta clase, segun la representación que tengan los
//    datos.

abstract class ComarcasRepository {
  // Obtiene una lista de Comarcas (pertenecientes a la provincia)
  Future<List<ComarcaSimple>> getComarcas(String provincia);

  // Obtiene información sobre una comarca concreta
  Future<Comarca?> infoComarca(String comarca);

  // Obtiene la lista de provincias
  Future<List<Provincia>> obtenerProvincias();
}
