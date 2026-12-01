import 'package:flutter/material.dart';

/// Punto de color que acompaña a un texto de estado (nunca va solo: el
/// texto siempre dice el estado).
class AppStatusDot extends StatelessWidget {
  const AppStatusDot({super.key, required this.color, this.size = 8});

  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}
