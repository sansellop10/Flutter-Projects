class Mensaje {
  final String id;
  final String texto;
  final bool soyYo;
  final DateTime timestamp;
  final String tipo; // 'texto', 'voz', 'imagen'

  Mensaje({
    required this.id,
    required this.texto,
    required this.soyYo,
    required this.timestamp,
    this.tipo = 'texto',
  });
}
