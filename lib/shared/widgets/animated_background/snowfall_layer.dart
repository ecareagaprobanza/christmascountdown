import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

import '../../../data/models/countdown/countdown_enums.dart';
import 'snowfall_painter.dart';
import 'snowflake.dart';

/// GPU-cheap particle snowfall: a single [Ticker]-driven repaint of simple
/// circles (no Lottie, no per-frame widget rebuilds) split into a back
/// layer (small/fast/sharp) and front layer (large/slow/blurred) for depth.
///
/// Respects both the app's own reduce-motion/snow-density preference and
/// the OS-level `MediaQuery.disableAnimations` accessibility setting —
/// either one freezes the layer on a static first frame instead of
/// animating, per the spec's battery/accessibility requirement.
class SnowfallLayer extends StatefulWidget {
  const SnowfallLayer({
    super.key,
    required this.density,
    this.reduceMotion = false,
    this.color = Colors.white,
  });

  final SnowDensity density;
  final bool reduceMotion;
  final Color color;

  @override
  State<SnowfallLayer> createState() => _SnowfallLayerState();
}

class _SnowfallLayerState extends State<SnowfallLayer> with SingleTickerProviderStateMixin {
  late final Ticker _ticker;
  final Random _random = Random();
  List<Snowflake> _flakes = const [];
  Duration _lastTick = Duration.zero;

  static const Map<SnowDensity, int> _particleCounts = {
    SnowDensity.off: 0,
    SnowDensity.light: 30,
    SnowDensity.medium: 70,
    SnowDensity.heavy: 130,
  };

  @override
  void initState() {
    super.initState();
    _rebuildFlakes();
    _ticker = createTicker(_onTick)..start();
  }

  @override
  void didUpdateWidget(covariant SnowfallLayer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.density != widget.density) {
      _rebuildFlakes();
    }
  }

  void _rebuildFlakes() {
    final count = _particleCounts[widget.density] ?? 0;
    _flakes = List.generate(count, (i) => Snowflake(depth: i / max(count - 1, 1), random: _random));
  }

  bool get _animationsDisabled =>
      widget.reduceMotion || widget.density == SnowDensity.off || MediaQuery.disableAnimationsOf(context);

  void _onTick(Duration elapsed) {
    if (_animationsDisabled) {
      _lastTick = elapsed;
      return;
    }
    final dt = (elapsed - _lastTick).inMicroseconds / Duration.microsecondsPerSecond;
    _lastTick = elapsed;
    if (dt <= 0 || dt > 0.25) return; // skip huge jumps (e.g. after a pause)
    for (final flake in _flakes) {
      flake.update(dt, _random);
    }
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _ticker.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_flakes.isEmpty) return const SizedBox.expand();
    return IgnorePointer(
      child: RepaintBoundary(
        child: CustomPaint(
          painter: SnowfallPainter(flakes: _flakes, color: widget.color),
          size: Size.infinite,
        ),
      ),
    );
  }
}
