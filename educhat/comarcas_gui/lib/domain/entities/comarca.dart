class Comarca {
  String comarca;
  String? capital;
  String? poblacion;
  String? img;
  String? desc;
  double? latitud;
  double? longitud;

  // Constructor con argumentos con nombre,
  // obligatorios y opcionales

  Comarca(
      {required this.comarca,
      this.capital,
      this.poblacion,
      this.img,
      this.desc,
      this.latitud,
      this.longitud});

  @override
  String toString() {
    return '''\x1B[34mnombre:\t\t\x1B[36m$comarca\n\x1B[0m
\x1B[34mcapital:\t\x1B[36m$capital\n\x1B[0m
\x1B[34mpoblacion:\t\x1B[36m${poblacion.toString()}\n\x1B[0m
\x1B[34mImagen:\t\t\x1B[36m$img\n\x1B[0m
\x1B[34mdescripción:\t\x1B[36m$desc\n\x1B[0m
\x1B[34mCoordenadas:\t\x1B[36m($latitud, $longitud)\x1B[0m''';
  }
}
