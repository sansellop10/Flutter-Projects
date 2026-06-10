import 'package:flutter/material.dart';

class MiBoton extends StatelessWidget {
  final String texto;
  final VoidCallback onPressed;

  const MiBoton({
    super.key,
    required this.texto,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      child: Text(texto),
    );
  }
}
