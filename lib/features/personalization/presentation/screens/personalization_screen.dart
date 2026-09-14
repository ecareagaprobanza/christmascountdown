import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../data/models/countdown/countdown_enums.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../../../shared/services/ads/banner_ad_widget.dart';
import '../../../../shared/widgets/animated_background/christmas_background.dart';
import '../../../../shared/widgets/glass/glass_panel.dart';
import '../../../countdown/application/countdown_providers.dart';

class PersonalizationScreen extends ConsumerWidget {
  const PersonalizationScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final prefs = ref.watch(countdownPreferencesProvider);
    final notifier = ref.read(countdownPreferencesProvider.notifier);
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: Colors.transparent,
      extendBodyBehindAppBar: true,
      appBar: AppBar(title: Text(l10n.personalizationTitle)),
      body: BannerAdScaffold(
        child: ChristmasBackground(
          snowDensity: prefs.snowDensity,
          reduceMotion: prefs.reduceMotion,
          scene: prefs.backgroundScene,
          child: SafeArea(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 60, 20, 32),
              children: [
                _Section(
                  title: l10n.personalizationBackgroundScene,
                  footnote: l10n.personalizationBackgroundFootnote,
                  child: Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: BackgroundScene.values.map((scene) {
                      return _ChoiceChip(
                        label: _sceneLabel(l10n, scene),
                        selected: prefs.backgroundScene == scene,
                        onTap: () => notifier.setBackgroundScene(scene),
                      );
                    }).toList(),
                  ),
                ),
                _Section(
                  title: l10n.personalizationColorTheme,
                  child: Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: CountdownColorTheme.values.map((theme) {
                      return _ColorSwatch(
                        color: _swatchFor(theme),
                        selected: prefs.colorTheme == theme,
                        onTap: () => notifier.setColorTheme(theme),
                      );
                    }).toList(),
                  ),
                ),
                _Section(
                  title: l10n.personalizationDisplayStyle,
                  child: Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: CountdownDisplayStyle.values.map((style) {
                      return _ChoiceChip(
                        label: _styleLabel(l10n, style),
                        selected: prefs.displayStyle == style,
                        onTap: () => notifier.setDisplayStyle(style),
                      );
                    }).toList(),
                  ),
                ),
                _Section(
                  title: l10n.personalizationSnowDensity,
                  child: Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: SnowDensity.values.map((density) {
                      return _ChoiceChip(
                        label: _densityLabel(l10n, density),
                        selected: prefs.snowDensity == density,
                        onTap: () => notifier.setSnowDensity(density),
                      );
                    }).toList(),
                  ),
                ),
                _Section(
                  title: l10n.personalizationReduceMotionSection,
                  child: SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(l10n.personalizationPauseAnimation),
                    subtitle: Text(l10n.personalizationPauseAnimationSubtitle),
                    value: prefs.reduceMotion,
                    onChanged: notifier.setReduceMotion,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _sceneLabel(AppLocalizations l10n, BackgroundScene scene) {
    switch (scene) {
      case BackgroundScene.santaAndReindeer:
        return l10n.sceneSantaReindeer;
      case BackgroundScene.decoratedTree:
        return l10n.sceneDecoratedTree;
      case BackgroundScene.fireplace:
        return l10n.sceneFireplace;
      case BackgroundScene.snowman:
        return l10n.sceneSnowman;
      case BackgroundScene.snowyLandscape:
        return l10n.sceneSnowyLandscape;
      case BackgroundScene.aurora:
        return l10n.sceneAurora;
    }
  }

  String _styleLabel(AppLocalizations l10n, CountdownDisplayStyle style) {
    switch (style) {
      case CountdownDisplayStyle.modern:
        return l10n.styleModern;
      case CountdownDisplayStyle.classic:
        return l10n.styleClassic;
      case CountdownDisplayStyle.minimal:
        return l10n.styleMinimal;
      case CountdownDisplayStyle.festive:
        return l10n.styleFestive;
    }
  }

  String _densityLabel(AppLocalizations l10n, SnowDensity density) {
    switch (density) {
      case SnowDensity.off:
        return l10n.densityOff;
      case SnowDensity.light:
        return l10n.densityLight;
      case SnowDensity.medium:
        return l10n.densityMedium;
      case SnowDensity.heavy:
        return l10n.densityHeavy;
    }
  }

  Color _swatchFor(CountdownColorTheme theme) {
    switch (theme) {
      case CountdownColorTheme.classicRedGreen:
        return AppColors.hollyGreen;
      case CountdownColorTheme.goldWinter:
        return AppColors.warmGold;
      case CountdownColorTheme.iceBlue:
        return AppColors.frostBlue;
      case CountdownColorTheme.candyCane:
        return AppColors.christmasRed;
    }
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.child, this.footnote});

  final String title;
  final Widget child;
  final String? footnote;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 10),
          GlassPanel(borderRadius: 20, child: child),
          if (footnote != null) ...[
            const SizedBox(height: 6),
            Text(
              footnote!,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.white60),
            ),
          ],
        ],
      ),
    );
  }
}

class _ChoiceChip extends StatelessWidget {
  const _ChoiceChip({required this.label, required this.selected, required this.onTap});

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: selected ? AppColors.christmasRed : Colors.white.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(999),
          border: Border.all(color: selected ? AppColors.warmGold : AppColors.glassBorder),
        ),
        child: Text(label, style: Theme.of(context).textTheme.labelMedium),
      ),
    );
  }
}

class _ColorSwatch extends StatelessWidget {
  const _ColorSwatch({required this.color, required this.selected, required this.onTap});

  final Color color;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        // 44dp: the commonly recommended minimum touch target size (was
        // 40dp, slightly under it).
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          border: Border.all(color: selected ? Colors.white : Colors.transparent, width: 3),
        ),
        child: selected ? const Icon(Icons.check, color: AppColors.nightBlue, size: 18) : null,
      ),
    );
  }
}
