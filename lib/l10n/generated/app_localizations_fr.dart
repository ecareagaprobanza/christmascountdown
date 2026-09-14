// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Compte à Rebours de Noël';

  @override
  String get christmasDay => 'Jour de Noël';

  @override
  String get christmasEve => 'Réveillon de Noël';

  @override
  String get untilChristmasDay => 'Avant le Jour de Noël';

  @override
  String get untilChristmasEve => 'Avant le Réveillon';

  @override
  String daysUntilChristmasYear(int year) {
    return 'Jours avant Noël $year';
  }

  @override
  String daysUntilChristmasEveYear(int year) {
    return 'Jours avant le Réveillon $year';
  }

  @override
  String get daysLabel => 'JOURS';

  @override
  String get hoursLabel => 'HEURES';

  @override
  String get minutesLabel => 'MIN';

  @override
  String get secondsLabel => 'SEC';

  @override
  String get adventCalendarTitle => 'Calendrier de l\'Avent';

  @override
  String get adventTodayReady => 'La case d\'aujourd\'hui vous attend';

  @override
  String get adventOpensDec1 => 'Ouvre le 1er décembre';

  @override
  String adventProgress(int opened, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      opened,
      locale: localeName,
      other: 'jours',
      one: 'jour',
    );
    return '$opened/$total $_temp0 débloqués';
  }

  @override
  String adventDayTitle(int day) {
    return 'Jour $day';
  }

  @override
  String get adventSetWallpaper => 'Définir comme fond d\'écran';

  @override
  String get adventPlayMiniGame => 'Jouer au mini-jeu du jour';

  @override
  String get adventWallpaperComingSoon =>
      'Les fonds d\'écran arrivent bientôt — ajoutez d\'abord vos photos de l\'Avent.';

  @override
  String get adventMiniGameComingSoon =>
      'Les mini-jeux arrivent dans une prochaine mise à jour !';

  @override
  String adventShareText(int day) {
    return 'Jour $day de mon compte à rebours du Calendrier de l\'Avent vers Noël ! 🎄🎁';
  }

  @override
  String adventTreeDaysUntilChristmas(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'jours',
      one: 'jour',
    );
    return '$days $_temp0 avant Noël';
  }

  @override
  String adventTreeDoorOpenToday(int day) {
    return 'La case $day est ouverte';
  }

  @override
  String get merryChristmas => 'Joyeux Noël !';

  @override
  String get merryChristmasSubtitle =>
      'Nous vous souhaitons une journée pleine de joie. À l\'année prochaine !';

  @override
  String get musicTitle => 'Musique de Noël';

  @override
  String get musicLoadError =>
      'Impossible de charger la playlist. Vérifiez votre connexion et réessayez.';

  @override
  String get musicEmptyPlaylist =>
      'Aucune playlist configurée pour le moment.\nAjoutez vos MP3 hébergés et l\'URL du JSON de playlist dans RemoteConfig.';

  @override
  String get musicNothingPlaying => 'Aucune lecture en cours';

  @override
  String get wishlistTitle => 'Liste de Préparatifs de Noël';

  @override
  String wishlistSortedProgress(int bought, int total) {
    return '$bought/$total terminés';
  }

  @override
  String get wishlistFilterAll => 'Tous';

  @override
  String get wishlistEmptyNone =>
      'Rien pour l\'instant — appuyez sur + pour ajouter un cadeau, une tâche ou un rappel 🎄';

  @override
  String get wishlistEmptyFiltered => 'Rien ne correspond à ce filtre';

  @override
  String get wishlistEditGift => 'Modifier l\'élément';

  @override
  String get wishlistAddGift => 'Ajouter à la liste';

  @override
  String get wishlistFieldRecipient => 'Destinataire';

  @override
  String get wishlistFieldGiftName => 'Cadeau';

  @override
  String get wishlistFieldPrice => 'Prix (facultatif)';

  @override
  String get wishlistFieldPriceInvalid => 'Entrez un prix valide';

  @override
  String get wishlistFieldLink => 'Lien (facultatif)';

  @override
  String get prepFieldTitle => 'Tâche';

  @override
  String get prepFieldNotes => 'Notes (facultatif)';

  @override
  String get prepCategoryGifts => 'Cadeaux';

  @override
  String get prepCategoryShopping => 'Courses';

  @override
  String get prepCategoryBaking => 'Pâtisserie';

  @override
  String get prepCategoryDecoration => 'Décoration';

  @override
  String get prepCategoryCards => 'Cartes';

  @override
  String get prepCategoryPhotos => 'Photos';

  @override
  String get personalizationTitle => 'Personnalisation';

  @override
  String get personalizationBackgroundScene => 'Décor de fond';

  @override
  String get personalizationBackgroundFootnote =>
      'Les décors illustrés complets arrivent bientôt — pour l\'instant, chaque choix teinte le ciel nocturne.';

  @override
  String get personalizationColorTheme =>
      'Thème de couleur du compte à rebours';

  @override
  String get personalizationDisplayStyle =>
      'Style d\'affichage du compte à rebours';

  @override
  String get personalizationSnowDensity => 'Densité de neige';

  @override
  String get personalizationReduceMotionSection =>
      'Réduire les animations / économie de batterie';

  @override
  String get personalizationPauseAnimation =>
      'Mettre en pause l\'animation de fond';

  @override
  String get personalizationPauseAnimationSubtitle =>
      'Fige la neige et les lumières scintillantes sur leur première image';

  @override
  String get sceneSantaReindeer => '🎅 Père Noël et rennes';

  @override
  String get sceneDecoratedTree => '🎄 Sapin décoré';

  @override
  String get sceneFireplace => '🔥 Cheminée';

  @override
  String get sceneSnowman => '⛄ Bonhomme de neige';

  @override
  String get sceneSnowyLandscape => '🏔️ Paysage enneigé';

  @override
  String get sceneAurora => '🌌 Aurore boréale';

  @override
  String get styleModern => 'Moderne';

  @override
  String get styleClassic => 'Classique';

  @override
  String get styleMinimal => 'Minimaliste';

  @override
  String get styleFestive => 'Festif';

  @override
  String get densityOff => 'Désactivée';

  @override
  String get densityLight => 'Légère';

  @override
  String get densityMedium => 'Moyenne';

  @override
  String get densityHeavy => 'Intense';

  @override
  String get widgetsGalleryTitle => 'Widgets d\'écran d\'accueil';

  @override
  String get widgetsSectionDesigns => 'Modèles de widget';

  @override
  String get widgetsSectionDesignsSubtitle =>
      'Choisissez une taille lorsque vous ajoutez le widget depuis votre écran d\'accueil. Toutes les tailles restent synchronisées automatiquement.';

  @override
  String get widgetsHowToAddTitle => 'Comment l\'ajouter manuellement';

  @override
  String get widgetsStep1Title => 'Appui long sur votre écran d\'accueil';

  @override
  String get widgetsStep1Desc =>
      'Touchez et maintenez une zone vide jusqu\'à ce que les icônes bougent ou qu\'un menu apparaisse.';

  @override
  String get widgetsStep2Title => 'Appuyez sur \"Widgets\" (ou le bouton +)';

  @override
  String get widgetsStep2Desc =>
      'Recherchez Compte à Rebours de Noël dans la liste des widgets disponibles.';

  @override
  String get widgetsStep3Title => 'Choisissez une taille et placez-le';

  @override
  String get widgetsStep3Desc =>
      'Faites glisser le widget sur votre écran d\'accueil, puis appuyez à l\'extérieur pour terminer.';

  @override
  String get widgetsAdLoading =>
      'Chargement de votre publicité récompensée — réessayez dans un instant.';

  @override
  String get widgetsWatchAdButton => 'Regarder une pub pour ajouter le widget';

  @override
  String get widgetsSeeHowButton => 'Voir comment l\'ajouter ci-dessous';

  @override
  String get widgetNotConfigured =>
      'Ouvrez l\'application pour configurer votre compte à rebours';

  @override
  String get widgetSkinTreeName => 'Sapin de Noël';

  @override
  String get widgetSkinWreathName => 'Couronne & Bougies';

  @override
  String get widgetSkinSnowmanName => 'Bonhomme de Neige Festif';

  @override
  String get widgetSkinSleighName => 'Le Traîneau du Père Noël';

  @override
  String get widgetSkinGingerbreadName => 'Maison en Pain d\'Épices';

  @override
  String get widgetSkinAuroraName => 'Aurore Nocturne';

  @override
  String get widgetSkinTreeTagline => 'Lumière, paix et chaleur du foyer';

  @override
  String get widgetSkinWreathTagline => 'De la chaleur dans chaque coin';

  @override
  String get widgetSkinSnowmanTagline => 'Chocolat chaud et éclats de rire';

  @override
  String get widgetSkinSleighTagline => 'Le Pôle Nord se prépare';

  @override
  String get widgetSkinGingerbreadTagline => 'Cannelle, miel et bonheur';

  @override
  String get widgetSkinAuroraTagline => 'La magie sous les étoiles';

  @override
  String get widgetSizeSmallLabel => 'Petit (2x2)';

  @override
  String get widgetSizeWideLabel => 'Moyen (4x2)';

  @override
  String get widgetsPreviewDaysToGo => 'jours restants';

  @override
  String widgetsPreviewDaysHours(int hours) {
    return 'jours, $hours h';
  }

  @override
  String get settingsTitle => 'Réglages';

  @override
  String get shareLabel => 'Partager';

  @override
  String get saveLabel => 'Enregistrer';

  @override
  String get formFieldRequired => 'Obligatoire';

  @override
  String comingSoon(String title) {
    return '$title — bientôt disponible';
  }

  @override
  String get navCountdown => 'Compte à rebours';

  @override
  String get navAdvent => 'Avent';

  @override
  String get navMusic => 'Musique';

  @override
  String get navWishlist => 'Préparatifs';

  @override
  String get onboardingReminderTitle => 'Quand souhaitez-vous être averti ?';

  @override
  String get onboardingReminderSubtitle =>
      'Nous vous enverrons un petit rappel par jour en décembre pour ne jamais manquer la case du jour.';

  @override
  String get onboardingContinue => 'Continuer';

  @override
  String get onboardingNotifTitle => 'Restez informé';

  @override
  String get onboardingNotifSubtitle =>
      'Activez les notifications pour recevoir ce rappel quotidien de l\'Avent. Modifiable à tout moment dans les Réglages.';

  @override
  String get onboardingAllow => 'Autoriser les notifications';

  @override
  String get onboardingSkip => 'Plus tard';

  @override
  String get settingsSectionLanguage => 'Langue';

  @override
  String get settingsLanguageSystemDefault => 'Langue du système';

  @override
  String get settingsSectionNotifications => 'Notifications';

  @override
  String get settingsAdventReminderTitle => 'Rappel de la case de l\'Avent';

  @override
  String get settingsAdventReminderSubtitle =>
      'Une notification par jour en décembre';

  @override
  String get settingsReminderTimeLabel => 'Heure du rappel';

  @override
  String get settingsSectionSound => 'Son';

  @override
  String get settingsSoundToggleTitle => 'Sons de l\'application';

  @override
  String get settingsSoundToggleSubtitle =>
      'Carillons et sons de célébration dans toute l\'application';

  @override
  String get settingsSectionAppearance => 'Apparence';

  @override
  String get settingsAppearanceSubtitle =>
      'Décor, couleurs, densité de neige et plus';

  @override
  String get settingsSectionWidgets => 'Widgets d\'écran d\'accueil';

  @override
  String get settingsWidgetsSubtitle =>
      'Parcourez et ajoutez le widget du compte à rebours à votre écran d\'accueil';

  @override
  String get settingsSectionAbout => 'À propos';

  @override
  String get settingsVersionLabel => 'Version';

  @override
  String get settingsRateApp => 'Noter l\'application';

  @override
  String countdownShareText(int days, String label) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days jours',
      one: '1 jour',
    );
    return 'Plus que $_temp0 avant $label ! 🎄 #ChristmasCountdown';
  }

  @override
  String shareDownloadCta(String url) {
    return 'Essaie-la toi aussi : $url';
  }

  @override
  String get settingsShareApp => 'Partager l\'application';

  @override
  String settingsShareAppMessage(int year, String packageName) {
    return 'Je compte les jours avant Noël $year avec cette application 🎄 https://play.google.com/store/apps/details?id=$packageName';
  }

  @override
  String get settingsPrivacyPolicy => 'Politique de confidentialité';

  @override
  String get settingsTermsOfService => 'Conditions d\'utilisation';

  @override
  String get settingsContactSupport => 'Contacter le support';
}
