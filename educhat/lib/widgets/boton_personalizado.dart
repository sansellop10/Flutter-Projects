import 'package:flutter/material.dart';

class BotonPersonalizado extends StatelessWidget {
  final IconData icono;
  final VoidCallback onPressed;
  final Color backgroundColor;

  const BotonPersonalizado({
    super.key,
    required this.icono,
    required this.onPressed,
    this.backgroundColor = const Color(0xFF008069),
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: backgroundColor,
      shape: const CircleBorder(),
      child: InkWell(
        onTap: onPressed,
        customBorder: const CircleBorder(),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Icon(icono, color: Colors.white),
        ),
      ),
    );
  }
}