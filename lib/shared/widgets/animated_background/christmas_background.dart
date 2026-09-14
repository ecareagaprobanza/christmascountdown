import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../data/models/countdown/countdown_enums.dart';
import 'silhouette_layer.dart';
import 'snowfall_layer.dart';
import 'twinkle_layer.dart';

/// The app's core visual signature: night-sky gradient + twinkling bokeh
/// lights + layered snowfall + a silhouette horizon, composed once so
/// every screen gets it identically by wrapping its content in this widget.
///
/// [child] is painted above all background layers, inside a [Stack], so
/// screens just supply their normal scrollable content.
class ChristmasBackground extends StatelessWidget {
  const ChristmasBackground({
    super.key,
    required this.child,
    this.snowDensity = SnowDensity.medium,
    this.reduceMotion = false,
    this.showSilhouette = true,
    this.scene = BackgroundScene.snowyLandscape,
  });

  final Widget child;
  final SnowDensity snowDensity;
  final bool reduceMotion;
  final bool showSilhouette;

  /// Until real illustrated scene art exists (see Personalization screen
  /// and the asset TODOs there), each scene is distinguished by a subtle
  /// gradient tint rather than a full illustration swap — better than the
  /// picker being a total no-op, cheap to replace later without touching
  /// any layout code.
  final BackgroundScene scene;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: _gradientFor(scene),
        ),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          TwinkleLayer(paused: reduceMotion),
          if (showSilhouette) const SilhouetteLayer(),
          SnowfallLayer(density: snowDensity, reduceMotion: reduceMotion),
          child,
        ],
      ),
    );
  }

  static List<Color> _gradientFor(BackgroundScene scene) {
    switch (scene) {
      case BackgroundScene.aurora:
        return const [Color(0xFF071021), Color(0xFF0F2A3D), Color(0xFF12433D), Color(0xFF1F5C4A)];
      case BackgroundScene.fireplace:
        return const [Color(0xFF0A1128), Color(0xFF2A1440), Color(0xFF4A2418), Color(0xFF6B3218)];
      case BackgroundScene.santaAndReindeer:
        return const [Color(0xFF0A1128), Color(0xFF241140), Color(0xFF3D1A2E), Color(0xFF5C1F2A)];
      case BackgroundScene.decoratedTree:
      case BackgroundScene.snowman:
      case BackgroundScene.snowyLandscape:
        return AppColors.nightSkyGradient;
    }
  }
}
