import 'package:flutter/material.dart';
import 'dart:math' as math;

class Bubble {
  double x;
  double y;
  final double size;
  final double speed;
  final Color color;

  Bubble({
    required this.x,
    required this.y,
    required this.size,
    required this.speed,
    required this.color,
  });
}

class BubblePainter extends CustomPainter {
  final List<Bubble> bubbles;
  final double animationValue;

  BubblePainter(this.bubbles, this.animationValue);

  @override
  void paint(Canvas canvas, Size size) {
    for (var bubble in bubbles) {
      // Update bubble position
      bubble.y =
          ((bubble.y - (bubble.speed * 0.002) + animationValue * bubble.speed) %
              1.2) -
          0.1;
      bubble.x =
          (bubble.x +
              math.sin(animationValue * 2 * math.pi * bubble.speed) * 0.001) %
          1.0;

      final paint = Paint()
        ..color = bubble.color
        ..style = PaintingStyle.fill;

      final center = Offset(bubble.x * size.width, bubble.y * size.height);

      // Draw bubble with gradient
      final gradient = RadialGradient(
        colors: [
          bubble.color.withOpacity(0.3),
          bubble.color.withOpacity(0.05),
          Colors.transparent,
        ],
        stops: [0.0, 0.7, 1.0],
      );

      paint.shader = gradient.createShader(
        Rect.fromCircle(center: center, radius: bubble.size),
      );

      canvas.drawCircle(center, bubble.size, paint);

      // Add shine effect
      final shinePaint = Paint()
        ..color = Colors.white.withOpacity(0.2)
        ..style = PaintingStyle.fill;

      canvas.drawCircle(
        center + Offset(-bubble.size * 0.3, -bubble.size * 0.3),
        bubble.size * 0.3,
        shinePaint,
      );
    }
  }

  @override
  bool shouldRepaint(BubblePainter oldDelegate) => true;
}
