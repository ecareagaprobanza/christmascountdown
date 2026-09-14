import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import 'snowflake.dart';

class SnowfallPainter extends CustomPainter {
  SnowfallPainter({required this.flakes, required this.color});

  final List<Snowflake> flakes;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    for (final flake in flakes) {
      final paint = Paint()
        ..color = color.withValues(alpha: flake.opacity)
        ..style = PaintingStyle.fill;

      // Front-layer (larger) flakes get a soft blur so they read as
      // out-of-focus foreground, matching the depth-of-field look.
      if (flake.depth > 0.6) {
        paint.maskFilter = ui.MaskFilter.blur(ui.BlurStyle.normal, flake.size * 0.25);
      }

      final center = Offset(flake.renderX * size.width, flake.y * size.height);
      canvas.drawCircle(center, flake.size, paint);
    }
  }

  @override
  bool shouldRepaint(covariant SnowfallPainter oldDelegate) => true;
}
