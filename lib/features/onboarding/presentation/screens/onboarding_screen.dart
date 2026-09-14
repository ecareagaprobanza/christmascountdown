import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_theme.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../../../shared/services/notifications/notification_service.dart';
import '../../../../shared/widgets/animated_background/christmas_background.dart';
import '../../../../shared/widgets/glass/glass_panel.dart';
import '../../../settings/application/settings_providers.dart';

/// First-run flow: asks for the advent-door reminder time, then requests
/// the OS notification permission. Shown by [AppSplashGate] in place of the
/// app until [UserSettings.onboardingCompleted] is true.
class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key, required this.onDone});

  final VoidCallback onDone;

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final _pageController = PageController();
  int _page = 0;
  TimeOfDay _reminderTime = const TimeOfDay(hour: 9, minute: 0);
  bool _finishing = false;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(context: context, initialTime: _reminderTime);
    if (picked != null && mounted) setState(() => _reminderTime = picked);
  }

  // Per spec: the OS permission prompt must fire the instant the user taps
  // "Continue" on the time step — not wait for a second explicit tap on
  // "Allow notifications" on the next page. The notifications step still
  // animates into view (so there's context behind the system dialog), but
  // the request itself kicks off immediately, in parallel with that
  // animation, rather than waiting on any further input.
  void _goToNotificationsStep() {
    _pageController.nextPage(duration: const Duration(milliseconds: 320), curve: Curves.easeOutCubic);
    _finish();
  }

  Future<void> _finish() async {
    if (_finishing) return;
    setState(() => _finishing = true);

    final notifier = ref.read(settingsProvider.notifier);
    notifier.setAdventReminderTime(_reminderTime);

    final granted = await NotificationService.instance.requestPermission();
    notifier.setNotificationsPermissionRequested(true);
    notifier.setAdventReminderEnabled(granted);
    notifier.completeOnboarding();

    if (mounted) widget.onDone();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    // Scaffold, not just ChristmasBackground: it's the nearest Material
    // ancestor for every Text below. Without one, Text falls back to
    // DefaultTextStyle.fallback()'s built-in bright yellow double
    // underline (a "you forgot a Material" debug aid) — every other screen
    // gets a proper DefaultTextStyle for free from its own Scaffold, but
    // onboarding runs before the router/AppShell mounts, so it has none to
    // inherit from.
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: ChristmasBackground(
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: PageView(
                  controller: _pageController,
                  physics: const NeverScrollableScrollPhysics(),
                  onPageChanged: (i) => setState(() => _page = i),
                  children: [
                    _ReminderTimeStep(
                      l10n: l10n,
                      reminderTime: _reminderTime,
                      onPickTime: _pickTime,
                      onContinue: _goToNotificationsStep,
                    ),
                    _NotificationsStep(l10n: l10n),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 24),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(2, (i) {
                    final active = i == _page;
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      width: active ? 22 : 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: active ? AppColors.warmGold : AppColors.snowWhite.withValues(alpha: 0.3),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    );
                  }),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ReminderTimeStep extends StatelessWidget {
  const _ReminderTimeStep({
    required this.l10n,
    required this.reminderTime,
    required this.onPickTime,
    required this.onContinue,
  });

  final AppLocalizations l10n;
  final TimeOfDay reminderTime;
  final VoidCallback onPickTime;
  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 28),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text('🎄', style: TextStyle(fontSize: 56)),
          const SizedBox(height: 20),
          Text(
            l10n.onboardingReminderTitle,
            textAlign: TextAlign.center,
            style: AppTextTheme.accentLockup(AppColors.snowWhite, size: 28),
          ),
          const SizedBox(height: 12),
          Text(
            l10n.onboardingReminderSubtitle,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.white70),
          ),
          const SizedBox(height: 32),
          GestureDetector(
            onTap: onPickTime,
            child: GlassPanel(
              borderRadius: 20,
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 18),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.access_time_rounded, color: AppColors.warmGold),
                  const SizedBox(width: 12),
                  Text(
                    reminderTime.format(context),
                    style: Theme.of(context)
                        .textTheme
                        .headlineSmall
                        ?.copyWith(color: AppColors.snowWhite, fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 40),
          _PrimaryButton(label: l10n.onboardingContinue, onTap: onContinue),
        ],
      ),
    );
  }
}

/// Shown while the OS permission prompt is up (or just resolved) — the
/// request itself already fired the instant "Continue" was tapped on the
/// previous step, so there's nothing left here for the user to tap.
class _NotificationsStep extends StatelessWidget {
  const _NotificationsStep({required this.l10n});

  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 28),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text('🔔', style: TextStyle(fontSize: 56)),
          const SizedBox(height: 20),
          Text(
            l10n.onboardingNotifTitle,
            textAlign: TextAlign.center,
            style: AppTextTheme.accentLockup(AppColors.snowWhite, size: 28),
          ),
          const SizedBox(height: 12),
          Text(
            l10n.onboardingNotifSubtitle,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.white70),
          ),
          const SizedBox(height: 40),
          const CircularProgressIndicator(strokeWidth: 2.5, color: AppColors.snowWhite),
        ],
      ),
    );
  }
}

class _PrimaryButton extends StatelessWidget {
  const _PrimaryButton({required this.label, required this.onTap});

  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: FilledButton(
        onPressed: onTap,
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.christmasRed,
          foregroundColor: AppColors.snowWhite,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
        child: Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
      ),
    );
  }
}
