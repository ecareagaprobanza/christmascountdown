import 'dart:math';

import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

class _TwinkleDot {
  _TwinkleDot(Random random)
      : x = random.nextDouble(),
        y = random.nextDouble() * 0.75, // keep bokeh out of the silhouette band
        size = 1.5 + random.nextDouble() * 3.0,
        phase = random.nextDouble() * pi * 2,
        speed = 0.3 + random.nextDouble() * 0.5,
        color = random.nextBool() ? AppColors.warmGold : AppColors.frostBlue;

  final double x;
  final double y;
  final double size;
  final double phase;
  final double speed;
  final Color color;
}

/// Subtle pulsing bokeh light dots in the night sky. A single looping
/// [AnimationController] drives all dots (one repaint, not N animations),
/// each offset by its own phase/speed so the twinkle reads as organic
/// rather than synchronized.
class TwinkleLayer extends StatefulWidget {
  const TwinkleLayer({super.key, this.count = 24, this.paused = false});

  final int count;
  final bool paused;

  @override
  State<TwinkleLayer> createState() => _TwinkleLayerState();
}

class _TwinkleLayerState extends State<TwinkleLayer> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final List<_TwinkleDot> _dots;

  @override
  void initState() {
    super.initState();
    final random = Random();
    _dots = List.generate(widget.count, (_) => _TwinkleDot(random));
    _controller = AnimationController(vsync: this, duration: const Duration(seconds: 12));
    if (!widget.paused) _controller.repeat();
  }

  @override
  void didUpdateWidget(covariant TwinkleLayer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.paused != oldWidget.paused) {
      if (widget.paused) {
        _controller.stop();
      } else {
        _controller.repeat();
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: RepaintBoundary(
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, _) {
            return CustomPaint(
              painter: _TwinklePainter(dots: _dots, t: _controller.value * pi * 2),
              size: Size.infinite,
            );
          },
        ),
      ),
    );
  }
}

class _TwinklePainter extends CustomPainter {
  _TwinklePainter({required this.dots, required this.t});

  final List<_TwinkleDot> dots;
  final double t;

  @override
  void paint(Canvas canvas, Size size) {
    for (final dot in dots) {
      final pulse = (sin(t * dot.speed + dot.phase) + 1) / 2; // 0..1
      final opacity = 0.12 + pulse * 0.20;
      final paint = Paint()..color = dot.color.withValues(alpha: opacity);
      canvas.drawCircle(Offset(dot.x * size.width, dot.y * size.height), dot.size, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _TwinklePainter oldDelegate) => oldDelegate.t != t;
}
