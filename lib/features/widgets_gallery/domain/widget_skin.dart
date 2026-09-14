import 'package:flutter/material.dart';

import '../../../../l10n/generated/app_localizations.dart';

/// Every look the home screen widget ships in — one entry per Android
/// `GlanceAppWidget`/receiver pair (see `CountdownGlanceWidget.kt`'s
/// `WidgetSkins` object, which mirrors these gradients/colors 1:1) so the
/// in-app gallery preview always matches what actually gets added to the
/// home screen.
enum WidgetSkin { tree, wreath, snowman, sleigh, gingerbread, aurora }

extension WidgetSkinMeta on WidgetSkin {
  /// Top-to-bottom gradient stops — kept in sync with `WidgetSkins` in
  /// CountdownGlanceWidget.kt.
  List<Color> get gradient => switch (this) {
        WidgetSkin.tree => const [Color(0xFF3FA34D), Color(0xFF0B4F3E), Color(0xFF0A1128)],
        WidgetSkin.wreath => const [Color(0xFF6B2B2B), Color(0xFF3A1414), Color(0xFF1B0E0E)],
        WidgetSkin.snowman => const [Color(0xFF2A4A6B), Color(0xFF10263F), Color(0xFF0A1128)],
        WidgetSkin.sleigh => const [Color(0xFF16233D), Color(0xFF0A1128), Color(0xFF060B1E)],
        WidgetSkin.gingerbread => const [Color(0xFF7A4A2A), Color(0xFF4A2E1F), Color(0xFF2A1810)],
        WidgetSkin.aurora => const [Color(0xFF0A1128), Color(0xFF1B1140), Color(0xFF2E1A47), Color(0xFF3D2350)],
      };

  Color get accent => switch (this) {
        WidgetSkin.sleigh => const Color(0xFFFFC978), // AppColors.windowLightWarm — a lit-cabin-window glow
        _ => const Color(0xFFD4AF37), // AppColors.warmGold
      };

  String get emoji => switch (this) {
        WidgetSkin.tree => '🎄',
        WidgetSkin.wreath => '🕯️',
        WidgetSkin.snowman => '⛄',
        WidgetSkin.sleigh => '🛷',
        WidgetSkin.gingerbread => '🍪',
        WidgetSkin.aurora => '🌌',
      };

  String name(AppLocalizations l10n) => switch (this) {
        WidgetSkin.tree => l10n.widgetSkinTreeName,
        WidgetSkin.wreath => l10n.widgetSkinWreathName,
        WidgetSkin.snowman => l10n.widgetSkinSnowmanName,
        WidgetSkin.sleigh => l10n.widgetSkinSleighName,
        WidgetSkin.gingerbread => l10n.widgetSkinGingerbreadName,
        WidgetSkin.aurora => l10n.widgetSkinAuroraName,
      };

  /// A short flavor line under the caption — also hardcoded per-language in
  /// `WidgetSkins` in CountdownGlanceWidget.kt (Kotlin has no access to
  /// Dart's ARB files, so the same copy is duplicated there; keep both in
  /// sync when editing).
  String tagline(AppLocalizations l10n) => switch (this) {
        WidgetSkin.tree => l10n.widgetSkinTreeTagline,
        WidgetSkin.wreath => l10n.widgetSkinWreathTagline,
        WidgetSkin.snowman => l10n.widgetSkinSnowmanTagline,
        WidgetSkin.sleigh => l10n.widgetSkinSleighTagline,
        WidgetSkin.gingerbread => l10n.widgetSkinGingerbreadTagline,
        WidgetSkin.aurora => l10n.widgetSkinAuroraTagline,
      };
}
