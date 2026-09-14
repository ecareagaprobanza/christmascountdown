import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/routing/app_router.dart';
import 'core/theme/app_theme.dart';
import 'features/settings/application/settings_providers.dart';
import 'l10n/generated/app_localizations.dart';
import 'shared/services/widget_bridge/home_widget_sync.dart';
import 'shared/widgets/app_splash_gate.dart';

class ChristmasCountdownApp extends ConsumerWidget {
  const ChristmasCountdownApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    HomeWidgetSync.attach(ref);

    return MaterialApp.router(
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.christmas(),
      routerConfig: appRouter,
      // Non-null forces this locale (an explicit choice made in Settings);
      // null lets `localeResolutionCallback` below match the device locale.
      locale: ref.watch(localeOverrideProvider),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      // Auto-detects the device language among the ones this app ships
      // translations for, falling back to English rather than whatever
      // Flutter's default resolver would otherwise pick.
      localeResolutionCallback: (deviceLocale, supportedLocales) {
        if (deviceLocale == null) return const Locale('en');
        for (final locale in supportedLocales) {
          if (locale.languageCode == deviceLocale.languageCode) return locale;
        }
        return const Locale('en');
      },
      // Runs consent (ATT/UMP) + the cold-start App Open ad attempt behind
      // a branded splash, established here (after MaterialApp) so it has
      // Directionality/Theme/Localizations already available.
      builder: (context, child) => AppSplashGate(child: child ?? const SizedBox.shrink()),
    );
  }
}
