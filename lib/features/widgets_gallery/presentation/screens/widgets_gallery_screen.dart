import 'dart:io' show Platform;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../../../shared/services/ads/banner_ad_widget.dart';
import '../../../../shared/services/ads/rewarded_ad_manager.dart';
import '../../../../shared/services/widget_bridge/home_widget_service.dart';
import '../../../../shared/widgets/animated_background/christmas_background.dart';
import '../../../../shared/widgets/glass/glass_panel.dart';
import '../../../countdown/application/countdown_providers.dart';
import '../../domain/widget_skin.dart';
import '../widgets/widget_preview_mockup.dart';

class WidgetsGalleryScreen extends ConsumerWidget {
  const WidgetsGalleryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final prefs = ref.watch(countdownPreferencesProvider);
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: Colors.transparent,
      extendBodyBehindAppBar: true,
      appBar: AppBar(title: Text(l10n.widgetsGalleryTitle)),
      body: BannerAdScaffold(
        child: ChristmasBackground(
        snowDensity: prefs.snowDensity,
        reduceMotion: prefs.reduceMotion,
        scene: prefs.backgroundScene,
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 60, 20, 32),
            children: [
              Text(
                l10n.widgetsSectionDesigns,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 4),
              Text(
                l10n.widgetsSectionDesignsSubtitle,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.white70),
              ),
              const SizedBox(height: 16),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    for (final skin in WidgetSkin.values) ...[
                      WidgetPreviewMockup(skin: skin, size: WidgetPreviewSize.wide),
                      const SizedBox(width: 14),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 28),
              const _AddWidgetButton(),
              const SizedBox(height: 28),
              Text(l10n.widgetsHowToAddTitle, style: Theme.of(context).textTheme.headlineSmall),
              const SizedBox(height: 12),
              _TutorialStep(
                number: 1,
                icon: Icons.touch_app_outlined,
                title: l10n.widgetsStep1Title,
                description: l10n.widgetsStep1Desc,
              ),
              _TutorialStep(
                number: 2,
                icon: Icons.add_circle_outline,
                title: l10n.widgetsStep2Title,
                description: l10n.widgetsStep2Desc,
              ),
              _TutorialStep(
                number: 3,
                icon: Icons.check_circle_outline,
                title: l10n.widgetsStep3Title,
                description: l10n.widgetsStep3Desc,
              ),
            ],
          ),
        ),
        ),
      ),
    );
  }
}

class _AddWidgetButton extends StatefulWidget {
  const _AddWidgetButton();

  @override
  State<_AddWidgetButton> createState() => _AddWidgetButtonState();
}

class _AddWidgetButtonState extends State<_AddWidgetButton> {
  bool? _androidPinSupported;

  @override
  void initState() {
    super.initState();
    if (Platform.isAndroid) {
      HomeWidgetService.isPinWidgetSupported().then((supported) {
        if (mounted) setState(() => _androidPinSupported = supported);
      });
    }
  }

  Future<void> _onAddWidgetPressed(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    if (!rewardedAdManager.isReady) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.widgetsAdLoading)));
      rewardedAdManager.preload();
      return;
    }
    final shown = await rewardedAdManager.show(
      onRewarded: () => HomeWidgetService.requestPinWidget(),
    );
    if (!shown && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.widgetsAdLoading)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    if (Platform.isAndroid && _androidPinSupported == true) {
      return FilledButton.icon(
        // Per spec: on Android, gate the instant "add to home screen"
        // action behind a rewarded ad ("Watch a short ad to add this
        // widget instantly"). `requestPinWidget` only runs inside
        // `onRewarded`, i.e. only after the user actually earns the reward.
        onPressed: () => _onAddWidgetPressed(context),
        icon: const Icon(Icons.add_to_home_screen),
        label: Text(l10n.widgetsWatchAdButton),
      );
    }
    // iOS (always) and unsupported Android launchers: there is no API to
    // add a widget programmatically, so scroll to the manual tutorial
    // instead of showing a dead-end button.
    return OutlinedButton.icon(
      onPressed: () => Scrollable.ensureVisible(
        context,
        alignment: 0.5,
        duration: const Duration(milliseconds: 400),
      ),
      icon: const Icon(Icons.arrow_downward),
      label: Text(l10n.widgetsSeeHowButton),
    );
  }
}

class _TutorialStep extends StatelessWidget {
  const _TutorialStep({
    required this.number,
    required this.icon,
    required this.title,
    required this.description,
  });

  final int number;
  final IconData icon;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: GlassPanel(
        borderRadius: 20,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 16,
              backgroundColor: AppColors.warmGold,
              child: Text('$number', style: const TextStyle(color: AppColors.nightBlue, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(width: 14),
            Icon(icon, color: AppColors.snowWhite.withValues(alpha: 0.85)),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 2),
                  Text(
                    description,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.white70),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
