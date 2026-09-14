import 'dart:ui';

import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

/// A translucent frosted panel used for cards, sheets, and the tab bar —
/// the app's take on iOS 26 "Liquid Glass" (real backdrop blur + a subtle
/// light-catching gradient + a hairline border) that also reads fine on
/// Android under Material 3 Expressive, so it's used platform-wide rather
/// than gated behind `Platform.isIOS`.
///
/// Uses [ContinuousRectangleBorder] (a real superellipse, not a plain
/// rounded rect) for the "continuous rounded corners" look the spec calls
/// for.
class GlassPanel extends StatelessWidget {
  const GlassPanel({
    super.key,
    required this.child,
    this.borderRadius = 28,
    this.padding = const EdgeInsets.all(20),
    this.blurSigma = 18,
    this.tint,
  });

  final Widget child;
  final double borderRadius;
  final EdgeInsetsGeometry padding;
  final double blurSigma;
  final Color? tint;

  @override
  Widget build(BuildContext context) {
    final shape = ContinuousRectangleBorder(borderRadius: BorderRadius.circular(borderRadius));
    // RepaintBoundary pins the blur to its own compositor layer so it
    // doesn't get dropped/flicker off for a frame while the panel scrolls
    // past other BackdropFilter layers (a known Impeller quirk).
    return RepaintBoundary(
      child: ClipPath(
        clipper: ShapeBorderClipper(shape: shape),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: blurSigma, sigmaY: blurSigma),
          child: DecoratedBox(
            decoration: ShapeDecoration(
              shape: shape.copyWith(
                side: const BorderSide(color: AppColors.glassBorder, width: 1),
              ),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  (tint ?? AppColors.glassTintLight).withValues(alpha: 0.18),
                  (tint ?? AppColors.glassTintDark).withValues(alpha: 0.10),
                ],
              ),
            ),
            child: Padding(padding: padding, child: child),
          ),
        ),
      ),
    );
  }
}
