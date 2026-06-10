import 'package:practica_examen/domain/repositories/comarcas_repositorio.dart';
import 'package:practica_examen/infrastructure/data_sources/comarcas_api.dart';
import 'package:practica_examen/infrastructure/repository/comarcas_repository_impl.dart';

class RepoSingleton {
  // Instancia privada estática
  static RepoSingleton? _instancia;

  // Referencia al repositorio (clase abstracta)
  late ComarcasRepository repo;

  // Constructor de factoria:
  // par asegurar que devolvemos una única instancia
  factory RepoSingleton() {
    _instancia ??= RepoSingleton._();
    return _instancia!;
  }

  // Constructor privado
  RepoSingleton._() {
    // Inicialización del repositorio
    final api = ComarcasApi(
      "https://node-comarques-rest-server-production.up.railway.app/api/comarques",
    );

    // Inyección de dependencias (inyectamos el repositorio)
    repo = ComarcasRepositoryImpl(api); // Inyecció de dependencias
  }
}
