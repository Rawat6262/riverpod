// confetti_particle.dart
import 'dart:math';
import 'package:flutter/material.dart';

class ConfettiParticle extends StatelessWidget {
  final int index;
  final AnimationController controller;
  const ConfettiParticle({super.key, required this.index, required this.controller});

  @override
  Widget build(BuildContext context) {
    final colors = [
      const Color(0xFF4F46E5),
      const Color(0xFFEC4899),
      const Color(0xFF10B981),
      const Color(0xFFF59E0B),
      const Color(0xFFEF4444),
    ];
    final shapes = [Icons.circle, Icons.star, Icons.favorite];

    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        final value = (controller.value + index * 0.1) % 1.0;
        final xOffset = (index % 5 - 2) * 60.0;
        final yOffset = -100 + (value * 300);
        final rotation = value * 6.28;
        final opacity = 1.0 - value;

        return Positioned(
          left: MediaQuery.of(context).size.width / 2 + xOffset,
          top: 100 + yOffset,
          child: Transform.rotate(
            angle: rotation,
            child: Opacity(
              opacity: opacity.clamp(0.0, 1.0),
              child: Icon(
                shapes[index % shapes.length],
                color: colors[index % colors.length],
                size: 12 + (index % 3) * 4,
              ),
            ),
          ),
        );
      },
    );
  }
}
