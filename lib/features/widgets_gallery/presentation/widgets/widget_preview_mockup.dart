import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_theme.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../domain/widget_skin.dart';

enum WidgetPreviewSize { small, wide }

/// A Flutter-drawn mockup of what the native home screen widget looks like
/// for a given [skin] — kept visually in sync with `WidgetSkins` in
/// `CountdownGlanceWidget.kt` (same gradient stops, emoji watermark,
/// tagline, and layout) so the in-app gallery preview never diverges from
/// what actually lands on the home screen.
class WidgetPreviewMockup extends StatelessWidget {
  const WidgetPreviewMockup({super.key, required this.skin, required this.size, this.days = 42});

  final WidgetSkin skin;
  final WidgetPreviewSize size;
  final int days;

  @override
  Widget build(BuildContext context) {
    final dims = switch (size) {
      WidgetPreviewSize.small => const Size(150, 150),
      WidgetPreviewSize.wide => const Size(300, 140),
    };
    final l10n = AppLocalizations.of(context);
    final gradient = skin.gradient;

    return ClipRRect(
      borderRadius: BorderRadius.circular(22),
      child: SizedBox(
        width: dims.width,
        height: dims.height,
        child: DecoratedBox(
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.glassBorder),
            gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: gradient),
          ),
          child: Stack(
            fit: StackFit.expand,
            children: [
              // Big, low-opacity emoji watermark anchored to a bottom
              // corner — decorative "illustration" without needing a
              // shipped image asset.
              Positioned(
                right: -14,
                bottom: -18,
                child: Opacity(
                  opacity: 0.28,
                  child: Text(skin.emoji, style: TextStyle(fontSize: size == WidgetPreviewSize.small ? 72 : 92)),
                ),
              ),
              const _SnowDots(),
              // Vignette so text stays legible over the busy background
              // without needing an opaque pill box.
              const DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.black26, Colors.transparent, Colors.black38],
                    stops: [0.0, 0.5, 1.0],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child: Text(
                            skin.name(l10n),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(fontSize: 10, color: skin.accent, fontWeight: FontWeight.w700),
                          ),
                        ),
                        Text(
                          size == WidgetPreviewSize.small ? l10n.widgetSizeSmallLabel : l10n.widgetSizeWideLabel,
                          style: const TextStyle(fontSize: 9, color: Colors.white54),
                        ),
                      ],
                    ),
                    Expanded(
                      child: Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              '$days',
                              style: AppTextTheme.countdownDigits(skin.accent, size: size == WidgetPreviewSize.small ? 34 : 46),
                            ),
                            Text(l10n.widgetsPreviewDaysToGo, style: const TextStyle(fontSize: 11, color: Colors.white70)),
                          ],
                        ),
                      ),
                    ),
                    Text(
                      skin.tagline(l10n),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 9, color: Colors.white60, fontStyle: FontStyle.italic),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A handful of fixed-position soft dots standing in for "snow" — cheap,
/// deterministic decoration matching the same trick used natively.
class _SnowDots extends StatelessWidget {
  const _SnowDots();

  static const _positions = [
    Offset(0.12, 0.18),
    Offset(0.32, 0.08),
    Offset(0.55, 0.22),
    Offset(0.78, 0.12),
    Offset(0.92, 0.30),
    Offset(0.18, 0.42),
  ];

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) => Stack(
        children: [
          for (final p in _positions)
            Positioned(
              left: constraints.maxWidth * p.dx,
              top: constraints.maxHeight * p.dy,
              child: Container(
                width: 3,
                height: 3,
                decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withValues(alpha: 0.55)),
              ),
            ),
        ],
      ),
    );
  }
}
