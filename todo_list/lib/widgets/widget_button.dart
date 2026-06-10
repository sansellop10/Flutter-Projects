import 'package:flutter/material.dart';

class WidgetButton extends StatelessWidget {
  final IconData icono;
  final VoidCallback onPressed;

  const WidgetButton({super.key, required this.icono, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Material(
      shape: const CircleBorder(),
      color: const Color.fromARGB(255, 23, 90, 69),
      child: InkWell(
        onTap: onPressed,
        customBorder: const CircleBorder(),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Icon(icono, color: const Color.fromARGB(255, 171, 182, 191)),
        ),
      ),
    );
  }
}
