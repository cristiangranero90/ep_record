import 'package:material_ui/material_ui.dart';

class SoundWavePainter extends CustomPainter {
  final List<double> points;
  final Color waveColor;
  SoundWavePainter({required this.points, required this.waveColor});

  @override
  void paint(Canvas canvas, Size size) {
    if (points.isEmpty) return;

    final paint = Paint()
      ..color = waveColor
      ..style = PaintingStyle.fill
      ..strokeCap = StrokeCap.round;

    final double spacing = 4.0;
    final int maxBars = 40;
    final double barWidth = (size.width - (spacing * (maxBars - 1))) / maxBars;

    for (int i = 0; i < points.length; i++) {
      // Escalamos la altura de la barra según el volumen real recibido
      double barHeight = points[i] * size.height;
      barHeight = barHeight.clamp(2.0, size.height); // Altura mínima estética

      double x = i * (barWidth + spacing);
      double yCenter = size.height / 2;

      // Dibujamos la barra simétrica desde el centro
      RRect rRect = RRect.fromRectAndRadius(
        Rect.fromLTRB(
          x,
          yCenter - (barHeight / 2),
          x + barWidth,
          yCenter + (barHeight / 2),
        ),
        Radius.circular(barWidth / 2),
      );

      canvas.drawRRect(rRect, paint);
    }
  }

  @override
  bool shouldRepaint(covariant SoundWavePainter oldDelegate) {
    return oldDelegate.points != points;
  }
}
