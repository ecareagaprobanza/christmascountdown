import 'dart:math';

/// A single snowflake particle. `depth` (0 = far/back, 1 = near/front)
/// drives size, speed, blur, and opacity together so back flakes read as
/// small/fast/sharp and front flakes as large/slow/soft, per spec.
class Snowflake {
  Snowflake({required this.depth, required Random random}) {
    _reset(random, initial: true);
  }

  final double depth;

  late double x; // 0..1, fraction of layer width
  late double y; // 0..1, fraction of layer height
  late double size;
  late double speed; // fraction of height per second
  late double drift; // horizontal sway amplitude, fraction of width
  late double driftPhase;
  late double opacity;

  void _reset(Random random, {bool initial = false}) {
    x = random.nextDouble();
    y = initial ? random.nextDouble() : -0.05;
    size = 1.5 + depth * 4.5 + random.nextDouble() * (1.0 + depth * 2.0);
    speed = (0.03 + random.nextDouble() * 0.03) * (0.4 + depth * 0.9);
    drift = 0.01 + depth * 0.03;
    driftPhase = random.nextDouble() * pi * 2;
    opacity = 0.35 + depth * 0.5 + random.nextDouble() * 0.15;
  }

  /// Advances the flake by [dtSeconds] and recycles it back to the top
  /// once it drifts below the visible area.
  void update(double dtSeconds, Random random) {
    y += speed * dtSeconds;
    driftPhase += dtSeconds * (0.5 + depth * 0.5);
    if (y > 1.05) {
      _reset(random);
    }
  }

  double get renderX => x + sin(driftPhase) * drift;
}
