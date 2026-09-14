import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_theme.dart';
import '../../features/onboarding/presentation/screens/onboarding_screen.dart';
import '../../features/settings/application/settings_providers.dart';
import '../../l10n/generated/app_localizations.dart';
import '../services/ads/app_open_ad_manager.dart';
import '../services/ads/consent_manager.dart';
import '../services/notifications/notification_service.dart';
import 'animated_background/christmas_background.dart';

/// Sits between the native launch screen and the real app: resolves
/// consent (ATT/UMP) and gives the App Open ad manager a bounded window to
/// show a cold-start ad, all behind this branded splash so there's never a
/// blank/white flash — per spec ("App Open Ad... with a branded
/// splash/loading state behind it").
///
/// This only runs once per process lifetime (cold start); warm resumes are
/// handled directly by [AppOpenAdManager]'s lifecycle observer showing the
/// ad over whatever screen is already on screen.
class AppSplashGate extends ConsumerStatefulWidget {
  const AppSplashGate({super.key, required this.child});

  final Widget child;

  @override
  ConsumerState<AppSplashGate> createState() => _AppSplashGateState();
}

class _AppSplashGateState extends ConsumerState<AppSplashGate> {
  bool _ready = false;
  bool _onboardingDone = false;

  @override
  void initState() {
    super.initState();
    _onboardingDone = ref.read(settingsProvider).onboardingCompleted;
    _prepare();
  }

  Future<void> _prepare() async {
    // Bounded overall: a stuck plugin call (bad network, first-run SDK
    // hiccup) must never leave the user stuck on the splash forever. If a
    // UMP consent form is genuinely on screen when this fires, the splash
    // simply drops away behind that native modal — harmless, since the
    // form doesn't depend on our widget tree.
    await Future<void>(() async {
      await ConsentManager.ensureReady();
      final settings = ref.read(settingsProvider);
      if (settings.onboardingCompleted) {
        // Reconciles the stored flag against the *actual* OS permission —
        // nothing else in the app ever re-checks this, so a permission
        // granted or revoked from outside the app (the OS app-settings
        // screen, a common real flow) would otherwise leave
        // adventReminderEnabled stuck at whatever onboarding originally
        // decided, silently breaking the reminder time picker in Settings.
        final granted = await NotificationService.instance.isPermissionGranted();
        if (granted != settings.adventReminderEnabled) {
          ref.read(settingsProvider.notifier).setAdventReminderEnabled(granted);
        } else if (granted) {
          // Re-arm the advent reminder on every cold start — see the doc
          // comment on scheduleAdventReminder for why this needs to happen
          // on launch rather than once.
          unawaited(
            NotificationService.instance
                .scheduleAdventReminder(hour: settings.reminderHour, minute: settings.reminderMinute),
          );
        }
        await appOpenAdManager.tryShowOnColdStart();
      }
    }).timeout(const Duration(seconds: 6), onTimeout: () {});
    if (mounted) setState(() => _ready = true);
  }

  @override
  Widget build(BuildContext context) {
    if (!_ready) return const _BrandedSplash();
    if (!_onboardingDone) {
      return OnboardingScreen(onDone: () => setState(() => _onboardingDone = true));
    }
    return widget.child;
  }
}

class _BrandedSplash extends StatelessWidget {
  const _BrandedSplash();

  @override
  Widget build(BuildContext context) {
    // Scaffold (not just ChristmasBackground) matters here beyond providing
    // a backgroundColor: it's also the nearest Material ancestor for the
    // Text widgets below. Without one, Flutter falls back to
    // DefaultTextStyle.fallback(), which bakes in a bright yellow double
    // underline as a "you forgot a Material" debug aid — every other screen
    // gets this for free from its own Scaffold, but this one (shown before
    // the router/AppShell even mounts) has no ancestor to inherit it from.
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: ChristmasBackground(
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: Image.asset('assets/icon/app_icon.png', width: 88, height: 88),
              ),
              const SizedBox(height: 16),
              Text(
                AppLocalizations.of(context).appTitle,
                style: AppTextTheme.accentLockup(AppColors.snowWhite, size: 28),
              ),
              const SizedBox(height: 24),
              const SizedBox(
                width: 28,
                height: 28,
                child: CircularProgressIndicator(strokeWidth: 2.5, color: AppColors.warmGold),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
