import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../../../shared/widgets/animated_background/christmas_background.dart';
import '../../../../shared/widgets/glass/glass_app_bar_background.dart';
import '../../../../shared/widgets/glass/glass_panel.dart';
import '../../../countdown/application/countdown_providers.dart';
import '../../application/settings_providers.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final backgroundPrefs = ref.watch(countdownPreferencesProvider);

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: Text(l10n.settingsTitle),
        flexibleSpace: const GlassAppBarBackground(),
      ),
      extendBodyBehindAppBar: true,
      // No ads on Settings, per spec.
      body: ChristmasBackground(
        snowDensity: backgroundPrefs.snowDensity,
        reduceMotion: backgroundPrefs.reduceMotion,
        scene: backgroundPrefs.backgroundScene,
        child: SafeArea(
          top: false,
          child: ListView(
            padding: EdgeInsets.fromLTRB(
              20,
              MediaQuery.of(context).padding.top + kToolbarHeight + 16,
              20,
              32,
            ),
            children: const [
              _LanguageSection(),
              SizedBox(height: 20),
              _NotificationsSection(),
              SizedBox(height: 20),
              _SoundSection(),
              SizedBox(height: 20),
              _ShortcutsSection(),
              SizedBox(height: 20),
              _AboutSection(),
            ],
          ),
        ),
      ),
    );
  }
}

class _LanguageSection extends ConsumerWidget {
  const _LanguageSection();

  static const _names = {
    'en': 'English',
    'es': 'Español',
    'fr': 'Français',
    'de': 'Deutsch',
    'it': 'Italiano',
    'pt': 'Português',
  };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final localeCode = ref.watch(settingsProvider).localeCode;
    final currentLabel = localeCode == null ? l10n.settingsLanguageSystemDefault : (_names[localeCode] ?? localeCode);

    return _SettingsSection(
      title: l10n.settingsSectionLanguage,
      child: _SettingsTile(
        leading: Icons.language_rounded,
        title: currentLabel,
        onTap: () => _openPicker(context, ref, l10n),
      ),
    );
  }

  Future<void> _openPicker(BuildContext context, WidgetRef ref, AppLocalizations l10n) async {
    final notifier = ref.read(settingsProvider.notifier);
    final current = ref.read(settingsProvider).localeCode;

    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.nightBlue,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 12),
              ListTile(
                title: Text(l10n.settingsLanguageSystemDefault),
                trailing: current == null ? const Icon(Icons.check, color: AppColors.warmGold) : null,
                onTap: () {
                  notifier.setLocale(null);
                  Navigator.of(sheetContext).pop();
                },
              ),
              for (final entry in kSupportedLocales)
                ListTile(
                  title: Text(_names[entry.languageCode] ?? entry.languageCode),
                  trailing: current == entry.languageCode ? const Icon(Icons.check, color: AppColors.warmGold) : null,
                  onTap: () {
                    notifier.setLocale(entry.languageCode);
                    Navigator.of(sheetContext).pop();
                  },
                ),
              const SizedBox(height: 12),
            ],
          ),
        );
      },
    );
  }
}

class _NotificationsSection extends ConsumerWidget {
  const _NotificationsSection();

  Future<void> _pickTime(BuildContext context, WidgetRef ref) async {
    final settings = ref.read(settingsProvider);
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: settings.reminderHour, minute: settings.reminderMinute),
    );
    if (picked != null) {
      ref.read(settingsProvider.notifier).setAdventReminderTime(picked);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final settings = ref.watch(settingsProvider);

    return _SettingsSection(
      title: l10n.settingsSectionNotifications,
      // Whether the reminder fires at all is decided by the OS notification
      // permission (asked once during onboarding) — this section only lets
      // the user change *when* it fires, not toggle it on/off.
      child: _SettingsTile(
        leading: Icons.access_time_rounded,
        title: l10n.settingsReminderTimeLabel,
        trailingText: TimeOfDay(hour: settings.reminderHour, minute: settings.reminderMinute).format(context),
        onTap: () => _pickTime(context, ref),
      ),
    );
  }
}

class _SoundSection extends ConsumerWidget {
  const _SoundSection();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final settings = ref.watch(settingsProvider);
    return _SettingsSection(
      title: l10n.settingsSectionSound,
      child: _SettingsSwitchTile(
        leading: Icons.volume_up_rounded,
        title: l10n.settingsSoundToggleTitle,
        subtitle: l10n.settingsSoundToggleSubtitle,
        value: settings.soundEnabled,
        onChanged: (value) => ref.read(settingsProvider.notifier).setSoundEnabled(value),
      ),
    );
  }
}

class _ShortcutsSection extends StatelessWidget {
  const _ShortcutsSection();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return _SettingsSection(
      title: l10n.settingsSectionAppearance,
      child: Column(
        children: [
          _SettingsTile(
            leading: Icons.palette_rounded,
            title: l10n.personalizationTitle,
            subtitle: l10n.settingsAppearanceSubtitle,
            onTap: () => context.push('/personalization'),
          ),
          const Divider(height: 1, color: AppColors.glassBorder),
          _SettingsTile(
            leading: Icons.widgets_rounded,
            title: l10n.settingsSectionWidgets,
            subtitle: l10n.settingsWidgetsSubtitle,
            onTap: () => context.push('/widgets-gallery'),
          ),
        ],
      ),
    );
  }
}

class _AboutSection extends StatelessWidget {
  const _AboutSection();

  Future<void> _launch(String url) => launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return _SettingsSection(
      title: l10n.settingsSectionAbout,
      child: Column(
        children: [
          _SettingsTile(
            leading: Icons.star_rounded,
            title: l10n.settingsRateApp,
            onTap: () => _launch(AppConstants.playStoreUrl()),
          ),
          const Divider(height: 1, color: AppColors.glassBorder),
          _SettingsTile(
            leading: Icons.ios_share_rounded,
            title: l10n.settingsShareApp,
            onTap: () => SharePlus.instance.share(
              ShareParams(
                text: l10n.settingsShareAppMessage(DateTime.now().month >= 12 && DateTime.now().day > 25
                    ? DateTime.now().year + 1
                    : DateTime.now().year, AppConstants.androidPackageName),
              ),
            ),
          ),
          const Divider(height: 1, color: AppColors.glassBorder),
          _SettingsTile(
            leading: Icons.privacy_tip_rounded,
            title: l10n.settingsPrivacyPolicy,
            onTap: () => _launch(AppConstants.privacyPolicyUrl),
          ),
          const Divider(height: 1, color: AppColors.glassBorder),
          _SettingsTile(
            leading: Icons.description_rounded,
            title: l10n.settingsTermsOfService,
            onTap: () => _launch(AppConstants.termsOfServiceUrl),
          ),
          const Divider(height: 1, color: AppColors.glassBorder),
          _SettingsTile(
            leading: Icons.mail_outline_rounded,
            title: l10n.settingsContactSupport,
            onTap: () => _launch('mailto:${AppConstants.supportEmail}'),
          ),
          const Divider(height: 1, color: AppColors.glassBorder),
          FutureBuilder<PackageInfo>(
            future: PackageInfo.fromPlatform(),
            builder: (context, snapshot) {
              final version = snapshot.hasData
                  ? '${snapshot.data!.version} (${snapshot.data!.buildNumber})'
                  : '…';
              return _SettingsTile(
                leading: Icons.info_outline_rounded,
                title: l10n.settingsVersionLabel,
                trailingText: version,
              );
            },
          ),
        ],
      ),
    );
  }
}

class _SettingsSection extends StatelessWidget {
  const _SettingsSection({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 10),
          child: Text(title, style: Theme.of(context).textTheme.titleMedium),
        ),
        GlassPanel(borderRadius: 20, padding: const EdgeInsets.symmetric(vertical: 4), child: child),
      ],
    );
  }
}

class _SettingsTile extends StatelessWidget {
  const _SettingsTile({
    required this.leading,
    required this.title,
    this.subtitle,
    this.trailingText,
    this.onTap,
  });

  final IconData leading;
  final String title;
  final String? subtitle;
  final String? trailingText;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(leading, color: AppColors.warmGold),
      title: Text(title, style: Theme.of(context).textTheme.bodyLarge),
      subtitle: subtitle == null
          ? null
          : Text(subtitle!, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.white60)),
      trailing: trailingText != null
          ? Text(trailingText!, style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.white70))
          : (onTap != null ? const Icon(Icons.chevron_right, color: Colors.white38) : null),
      onTap: onTap,
    );
  }
}

class _SettingsSwitchTile extends StatelessWidget {
  const _SettingsSwitchTile({
    required this.leading,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  final IconData leading;
  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return SwitchListTile(
      secondary: Icon(leading, color: AppColors.warmGold),
      title: Text(title, style: Theme.of(context).textTheme.bodyLarge),
      subtitle: Text(subtitle, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.white60)),
      value: value,
      onChanged: onChanged,
      activeThumbColor: AppColors.christmasRed,
    );
  }
}
