// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'Weihnachts-Countdown';

  @override
  String get christmasDay => 'Weihnachtstag';

  @override
  String get christmasEve => 'Heiligabend';

  @override
  String get untilChristmasDay => 'Bis Weihnachten';

  @override
  String get untilChristmasEve => 'Bis Heiligabend';

  @override
  String daysUntilChristmasYear(int year) {
    return 'Tage bis Weihnachten $year';
  }

  @override
  String daysUntilChristmasEveYear(int year) {
    return 'Tage bis Heiligabend $year';
  }

  @override
  String get daysLabel => 'TAGE';

  @override
  String get hoursLabel => 'STD';

  @override
  String get minutesLabel => 'MIN';

  @override
  String get secondsLabel => 'SEK';

  @override
  String get adventCalendarTitle => 'Adventskalender';

  @override
  String get adventTodayReady => 'Das heutige Türchen wartet auf dich';

  @override
  String get adventOpensDec1 => 'Öffnet am 1. Dezember';

  @override
  String adventProgress(int opened, int total) {
    return '$opened/$total Türchen geöffnet';
  }

  @override
  String adventDayTitle(int day) {
    return 'Tag $day';
  }

  @override
  String get adventSetWallpaper => 'Als Hintergrundbild festlegen';

  @override
  String get adventPlayMiniGame => 'Heutiges Minispiel spielen';

  @override
  String get adventWallpaperComingSoon =>
      'Hintergrundbilder kommen bald — füge zuerst deine Adventsfotos hinzu.';

  @override
  String get adventMiniGameComingSoon =>
      'Minispiele kommen in einem zukünftigen Update!';

  @override
  String adventShareText(int day) {
    return 'Tag $day meines Adventskalender-Countdowns bis Weihnachten! 🎄🎁';
  }

  @override
  String adventTreeDaysUntilChristmas(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Tage',
      one: 'Tag',
    );
    return 'Noch $days $_temp0 bis Weihnachten';
  }

  @override
  String adventTreeDoorOpenToday(int day) {
    return 'Türchen $day ist geöffnet';
  }

  @override
  String get merryChristmas => 'Frohe Weihnachten!';

  @override
  String get merryChristmasSubtitle =>
      'Wir wünschen dir einen wunderschönen Tag. Bis nächstes Jahr!';

  @override
  String get musicTitle => 'Weihnachtsmusik';

  @override
  String get musicLoadError =>
      'Wiedergabeliste konnte nicht geladen werden. Prüfe deine Verbindung und versuche es erneut.';

  @override
  String get musicEmptyPlaylist =>
      'Noch keine Wiedergabeliste konfiguriert.\nFüge deine gehosteten MP3s und die Playlist-JSON-URL in RemoteConfig hinzu.';

  @override
  String get musicNothingPlaying => 'Gerade läuft nichts';

  @override
  String get wishlistTitle => 'Weihnachts-Vorbereitungsliste';

  @override
  String wishlistSortedProgress(int bought, int total) {
    return '$bought/$total erledigt';
  }

  @override
  String get wishlistFilterAll => 'Alle';

  @override
  String get wishlistEmptyNone =>
      'Hier ist noch nichts — tippe auf +, um ein Geschenk, eine Aufgabe oder Erinnerung hinzuzufügen 🎄';

  @override
  String get wishlistEmptyFiltered => 'Nichts entspricht diesem Filter';

  @override
  String get wishlistEditGift => 'Eintrag bearbeiten';

  @override
  String get wishlistAddGift => 'Zur Liste hinzufügen';

  @override
  String get wishlistFieldRecipient => 'Empfänger';

  @override
  String get wishlistFieldGiftName => 'Geschenk';

  @override
  String get wishlistFieldPrice => 'Preis (optional)';

  @override
  String get wishlistFieldPriceInvalid => 'Gib einen gültigen Preis ein';

  @override
  String get wishlistFieldLink => 'Link (optional)';

  @override
  String get prepFieldTitle => 'Aufgabe';

  @override
  String get prepFieldNotes => 'Notizen (optional)';

  @override
  String get prepCategoryGifts => 'Geschenke';

  @override
  String get prepCategoryShopping => 'Einkaufen';

  @override
  String get prepCategoryBaking => 'Backen';

  @override
  String get prepCategoryDecoration => 'Dekoration';

  @override
  String get prepCategoryCards => 'Karten';

  @override
  String get prepCategoryPhotos => 'Fotos';

  @override
  String get personalizationTitle => 'Personalisierung';

  @override
  String get personalizationBackgroundScene => 'Hintergrundszene';

  @override
  String get personalizationBackgroundFootnote =>
      'Vollständig illustrierte Szenen kommen bald — bis dahin färbt jede Auswahl nur den Nachthimmel.';

  @override
  String get personalizationColorTheme => 'Farbthema des Countdowns';

  @override
  String get personalizationDisplayStyle => 'Anzeigestil des Countdowns';

  @override
  String get personalizationSnowDensity => 'Schneedichte';

  @override
  String get personalizationReduceMotionSection =>
      'Bewegung reduzieren / Akkusparmodus';

  @override
  String get personalizationPauseAnimation => 'Hintergrundanimation pausieren';

  @override
  String get personalizationPauseAnimationSubtitle =>
      'Friert Schnee und Lichterglanz auf dem ersten Bild ein';

  @override
  String get sceneSantaReindeer => '🎅 Weihnachtsmann & Rentiere';

  @override
  String get sceneDecoratedTree => '🎄 Geschmückter Baum';

  @override
  String get sceneFireplace => '🔥 Kamin';

  @override
  String get sceneSnowman => '⛄ Schneemann';

  @override
  String get sceneSnowyLandscape => '🏔️ Verschneite Landschaft';

  @override
  String get sceneAurora => '🌌 Polarlicht';

  @override
  String get styleModern => 'Modern';

  @override
  String get styleClassic => 'Klassisch';

  @override
  String get styleMinimal => 'Minimalistisch';

  @override
  String get styleFestive => 'Festlich';

  @override
  String get densityOff => 'Aus';

  @override
  String get densityLight => 'Leicht';

  @override
  String get densityMedium => 'Mittel';

  @override
  String get densityHeavy => 'Stark';

  @override
  String get widgetsGalleryTitle => 'Homescreen-Widgets';

  @override
  String get widgetsSectionDesigns => 'Widget-Designs';

  @override
  String get widgetsSectionDesignsSubtitle =>
      'Wähle eine Größe, wenn du das Widget von deinem Homescreen aus hinzufügst. Alle Größen bleiben automatisch synchron.';

  @override
  String get widgetsHowToAddTitle => 'So fügst du es manuell hinzu';

  @override
  String get widgetsStep1Title => 'Homescreen lange gedrückt halten';

  @override
  String get widgetsStep1Desc =>
      'Berühre und halte eine leere Stelle, bis die Symbole wackeln oder ein Menü erscheint.';

  @override
  String get widgetsStep2Title =>
      'Tippe auf \"Widgets\" (oder das Plus-Symbol)';

  @override
  String get widgetsStep2Desc =>
      'Suche Weihnachts-Countdown in der Liste der verfügbaren Widgets.';

  @override
  String get widgetsStep3Title => 'Größe wählen und platzieren';

  @override
  String get widgetsStep3Desc =>
      'Ziehe das Widget auf deinen Homescreen und tippe dann daneben, um abzuschließen.';

  @override
  String get widgetsAdLoading =>
      'Deine Prämienanzeige wird geladen — versuche es gleich noch einmal.';

  @override
  String get widgetsWatchAdButton => 'Anzeige ansehen, um Widget hinzuzufügen';

  @override
  String get widgetsSeeHowButton => 'Unten ansehen, wie es geht';

  @override
  String get widgetNotConfigured =>
      'Öffne die App, um deinen Countdown einzurichten';

  @override
  String get widgetSkinTreeName => 'Weihnachtsbaum';

  @override
  String get widgetSkinWreathName => 'Kranz & Kerzen';

  @override
  String get widgetSkinSnowmanName => 'Festlicher Schneemann';

  @override
  String get widgetSkinSleighName => 'Santas Schlitten';

  @override
  String get widgetSkinGingerbreadName => 'Lebkuchenhaus';

  @override
  String get widgetSkinAuroraName => 'Nächtliche Aurora';

  @override
  String get widgetSkinTreeTagline => 'Licht, Frieden und Geborgenheit';

  @override
  String get widgetSkinWreathTagline => 'Wärme in jeder Ecke';

  @override
  String get widgetSkinSnowmanTagline => 'Heiße Schokolade & Lachen';

  @override
  String get widgetSkinSleighTagline => 'Der Nordpol bereitet sich vor';

  @override
  String get widgetSkinGingerbreadTagline => 'Zimt, Honig und Glück';

  @override
  String get widgetSkinAuroraTagline => 'Magie unter den Sternen';

  @override
  String get widgetSizeSmallLabel => 'Klein (2x2)';

  @override
  String get widgetSizeWideLabel => 'Mittel (4x2)';

  @override
  String get widgetsPreviewDaysToGo => 'Tage verbleibend';

  @override
  String widgetsPreviewDaysHours(int hours) {
    return 'Tage, $hours Std';
  }

  @override
  String get settingsTitle => 'Einstellungen';

  @override
  String get shareLabel => 'Teilen';

  @override
  String get saveLabel => 'Speichern';

  @override
  String get formFieldRequired => 'Erforderlich';

  @override
  String comingSoon(String title) {
    return '$title — demnächst verfügbar';
  }

  @override
  String get navCountdown => 'Countdown';

  @override
  String get navAdvent => 'Advent';

  @override
  String get navMusic => 'Musik';

  @override
  String get navWishlist => 'Vorbereitung';

  @override
  String get onboardingReminderTitle => 'Wann sollen wir dich erinnern?';

  @override
  String get onboardingReminderSubtitle =>
      'Wir schicken dir im Dezember täglich eine kurze Erinnerung, damit du das heutige Türchen nie verpasst.';

  @override
  String get onboardingContinue => 'Weiter';

  @override
  String get onboardingNotifTitle => 'Bleib auf dem Laufenden';

  @override
  String get onboardingNotifSubtitle =>
      'Aktiviere Benachrichtigungen für die tägliche Adventserinnerung. Du kannst das jederzeit in den Einstellungen ändern.';

  @override
  String get onboardingAllow => 'Benachrichtigungen erlauben';

  @override
  String get onboardingSkip => 'Nicht jetzt';

  @override
  String get settingsSectionLanguage => 'Sprache';

  @override
  String get settingsLanguageSystemDefault => 'Systemsprache';

  @override
  String get settingsSectionNotifications => 'Benachrichtigungen';

  @override
  String get settingsAdventReminderTitle => 'Türchen-Erinnerung';

  @override
  String get settingsAdventReminderSubtitle =>
      'Eine Benachrichtigung pro Tag im Dezember';

  @override
  String get settingsReminderTimeLabel => 'Uhrzeit der Erinnerung';

  @override
  String get settingsSectionSound => 'Ton';

  @override
  String get settingsSoundToggleTitle => 'App-Töne';

  @override
  String get settingsSoundToggleSubtitle =>
      'Glockenspiele und Feiersounds in der ganzen App';

  @override
  String get settingsSectionAppearance => 'Erscheinungsbild';

  @override
  String get settingsAppearanceSubtitle =>
      'Hintergrund, Farben, Schneedichte und mehr';

  @override
  String get settingsSectionWidgets => 'Homescreen-Widgets';

  @override
  String get settingsWidgetsSubtitle =>
      'Countdown-Widget durchsuchen und zum Homescreen hinzufügen';

  @override
  String get settingsSectionAbout => 'Über die App';

  @override
  String get settingsVersionLabel => 'Version';

  @override
  String get settingsRateApp => 'App bewerten';

  @override
  String countdownShareText(int days, String label) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days Tage',
      one: '1 Tag',
    );
    return 'Noch $_temp0 bis $label! 🎄 #ChristmasCountdown';
  }

  @override
  String shareDownloadCta(String url) {
    return 'Probier sie auch aus: $url';
  }

  @override
  String get settingsShareApp => 'App teilen';

  @override
  String settingsShareAppMessage(int year, String packageName) {
    return 'Ich zähle mit dieser App die Tage bis Weihnachten $year 🎄 https://play.google.com/store/apps/details?id=$packageName';
  }

  @override
  String get settingsPrivacyPolicy => 'Datenschutzerklärung';

  @override
  String get settingsTermsOfService => 'Nutzungsbedingungen';

  @override
  String get settingsContactSupport => 'Support kontaktieren';
}
