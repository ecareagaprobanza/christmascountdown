import 'dart:ui';

import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

/// Frosted-glass backdrop for a transparent [AppBar]'s `flexibleSpace`, in
/// the same near-opaque style as the bottom nav bar / mini-player
/// ([AppColors.glassFillDark]).
///
/// Screens here pair `extendBodyBehindAppBar: true` with a scrolling body so
/// content can slide up underneath the app bar — but the app's default
/// [AppBarTheme] is fully transparent, so without this, scrolled content
/// shows straight through and visually collides with the title/back button.
/// Blurring + dimming whatever sits behind the app bar prevents that
/// collision while still reading as part of the same night-sky background
/// rather than a flat, mismatched solid bar.
class GlassAppBarBackground extends StatelessWidget {
  const GlassAppBarBackground({super.key});

  @override
  Widget build(BuildContext context) {
    // RepaintBoundary pins the blur to its own compositor layer, same as
    // GlassPanel, so it doesn't flicker off for a frame under Impeller while
    // the body scrolls past it.
    //
    // SizedBox.expand is load-bearing: `flexibleSpace` is laid out inside a
    // Stack with StackFit.passthrough, so a plain ColoredBox with no child
    // (unlike Container, which special-cases this) collapses to
    // `constraints.smallest` — i.e. zero size, painting nothing — without
    // something here forcing it to `constraints.biggest` instead.
    return RepaintBoundary(
      child: SizedBox.expand(
        child: ClipRect(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
            child: const ColoredBox(color: AppColors.glassFillDark),
          ),
        ),
      ),
    );
  }
}
