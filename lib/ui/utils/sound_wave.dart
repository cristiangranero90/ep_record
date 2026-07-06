import 'dart:math';
import 'package:flutter/material.dart';

class SoundWavePainter extends CustomPainter {
  final double volume; // Valor entre 0.0 y 1.0
  final Color barColor;
  final int barCount = 30; // Cantidad de barras en pantalla

  SoundWavePainter({required this.volume, required this.barColor});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = barColor
      ..style = PaintingStyle.fill
      ..strokeCap = StrokeCap.round;

    final double spacing = 4.0; // Espacio entre barras
    final double totalSpacing = spacing * (barCount - 1);
    final double barWidth = (size.width - totalSpacing) / barCount;

    final Random random = Random(
      42,
    ); // Semilla fija para que la animación no salte bruscamente

    for (int i = 0; i < barCount; i++) {
      // Calculamos una altura base aleatoria escalada por el volumen actual
      double randomFactor = 0.2 + random.nextDouble() * 0.8;
      // Si el volumen es 0, dejamos una altura mínima estética
      double barHeight = (volume * size.height * randomFactor).clamp(
        6.0,
        size.height,
      );

      // Posición X de la barra actual
      double x = i * (barWidth + spacing);

      // Centramos verticalmente las barras en el lienzo
      double yTop = (size.height - barHeight) / 2;
      double yBottom = yTop + barHeight;

      // Dibujamos la barra con bordes redondeados
      RRect rRect = RRect.fromRectAndRadius(
        Rect.fromLTRB(x, yTop, x + barWidth, yBottom),
        Radius.circular(barWidth / 2),
      );

      canvas.drawRRect(rRect, paint);
    }
  }

  @override
  bool shouldRepaint(covariant SoundWavePainter oldDelegate) {
    // Solo redibuja si el volumen cambia
    return oldDelegate.volume != volume;
  }
}
