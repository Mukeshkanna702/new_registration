import 'package:flutter/material.dart';
import 'dart:math' as math;

class Particle {
  double x;
  double y;
  final double size;
  final double speed;

  Particle({
    required this.x,
    required this.y,
    required this.size,
    required this.speed,
  });
}

class ParticlePainter extends CustomPainter {
  final List<Particle> particles;
  final double animationValue;

  ParticlePainter(this.particles, this.animationValue);

  @override
  void paint(Canvas canvas, Size size) {
    for (var particle in particles) {
      particle.y =
          ((particle.y -
                  (particle.speed * 0.002) +
                  animationValue * particle.speed) %
              1.2) -
          0.1;
      particle.x =
          (particle.x +
              math.sin(animationValue * 2 * math.pi * particle.speed) * 0.001) %
          1.0;

      final paint = Paint()
        ..color = Colors.white.withOpacity(0.3)
        ..style = PaintingStyle.fill;

      final center = Offset(particle.x * size.width, particle.y * size.height);

      canvas.drawCircle(center, particle.size, paint);
    }
  }

  @override
  bool shouldRepaint(ParticlePainter oldDelegate) => true;
}
