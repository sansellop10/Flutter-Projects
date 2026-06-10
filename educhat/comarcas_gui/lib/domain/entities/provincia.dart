class Provincia {
  String nombre; // Declaramos el nombre
  String? imagen; // La url a la imagen es nul·lable

  /* 
  Constructor con argumentos con nombre: 
   - nombre es obligatorio, y 
   - imagen opcional.
  */

  Provincia({
    required this.nombre,
    this.imagen,
  });

  @override
  String toString() => '''\x1B[34mNombre:\t\x1B[36m$nombre\x1B[0m
\x1B[34mImagen:\t\x1B[36m$imagen\n\x1B[0m''';
}
