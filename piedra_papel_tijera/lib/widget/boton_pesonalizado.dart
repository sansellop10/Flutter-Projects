import 'package:flutter/material.dart';

class BotonPesonalizado extends StatelessWidget {
  final VoidCallback onPressed;
  final IconData icon;
  final Color backgroundColor;

  const BotonPesonalizado({
    super.key,
    required this.onPressed,
    required this.icon,
    required this.backgroundColor,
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
          padding: EdgeInsetsGeometry.all(20),
          child: Icon(icon, color: Colors.blue,),
        ),
      ),
    );
  }
}