import 'dart:math';

import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

/// Procedurally-drawn pine trees and distant houses with warm lit windows,
/// anchored to the bottom of the screen. This is a placeholder for a hand
/// illustrated background scene (see [BackgroundScene] in Personalization)
/// — it needs no image assets, so every screen has a finished-looking
/// horizon from day one; swap in real illustrations per-scene later
/// without touching any layout code.
class SilhouetteLayer extends StatelessWidget {
  const SilhouetteLayer({super.key, this.heightFraction = 0.22});

  final double heightFraction;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: FractionallySizedBox(
        widthFactor: 1,
        heightFactor: heightFraction,
        child: const RepaintBoundary(
          child: CustomPaint(painter: _SilhouettePainter(), size: Size.infinite),
        ),
      ),
    );
  }
}

class _SilhouettePainter extends CustomPainter {
  const _SilhouettePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final fill = Paint()..color = AppColors.silhouette;
    final path = Path()..moveTo(0, size.height);
    final windows = <Rect>[];

    final random = Random(7); // fixed seed: stable "random" skyline
    double x = 0;
    while (x < size.width) {
      final isTree = random.nextDouble() < 0.62;
      final segmentWidth = size.width * (isTree ? 0.05 + random.nextDouble() * 0.04 : 0.09 + random.nextDouble() * 0.05);
      if (isTree) {
        _addPineTree(path, x, segmentWidth, size.height, random);
      } else {
        _addHouse(path, x, segmentWidth, size.height, random, windows);
      }
      x += segmentWidth;
    }

    path
      ..lineTo(size.width, size.height)
      ..close();
    canvas.drawPath(path, fill);

    // Windows draw on top of the filled silhouette so they read as lit.
    final windowPaint = Paint()..color = AppColors.windowLightWarm.withValues(alpha: 0.85);
    for (final rect in windows) {
      canvas.drawRect(rect, windowPaint);
    }
  }

  void _addPineTree(Path path, double x, double w, double baseY, Random random) {
    final treeHeight = baseY * (0.55 + random.nextDouble() * 0.4);
    final top = baseY - treeHeight;
    final cx = x + w / 2;
    path.lineTo(x, baseY);
    path.lineTo(cx, top);
    path.lineTo(x + w, baseY);
  }

  void _addHouse(Path path, double x, double w, double baseY, Random random, List<Rect> windows) {
    final houseHeight = baseY * (0.28 + random.nextDouble() * 0.18);
    final roofHeight = houseHeight * 0.45;
    final wallTop = baseY - houseHeight + roofHeight;
    path
      ..lineTo(x, baseY)
      ..lineTo(x, wallTop)
      ..lineTo(x + w / 2, baseY - houseHeight)
      ..lineTo(x + w, wallTop)
      ..lineTo(x + w, baseY);

    final windowSize = w * 0.16;
    windows.add(
      Rect.fromCenter(
        center: Offset(x + w / 2, wallTop + (baseY - wallTop) * 0.55),
        width: windowSize,
        height: windowSize,
      ),
    );
  }

  @override
  bool shouldRepaint(covariant _SilhouettePainter oldDelegate) => false;
}
