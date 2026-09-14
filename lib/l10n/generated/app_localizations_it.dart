// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appTitle => 'Conto alla Rovescia di Natale';

  @override
  String get christmasDay => 'Giorno di Natale';

  @override
  String get christmasEve => 'Vigilia di Natale';

  @override
  String get untilChristmasDay => 'Al Giorno di Natale';

  @override
  String get untilChristmasEve => 'Alla Vigilia di Natale';

  @override
  String daysUntilChristmasYear(int year) {
    return 'Giorni al Natale $year';
  }

  @override
  String daysUntilChristmasEveYear(int year) {
    return 'Giorni alla Vigilia $year';
  }

  @override
  String get daysLabel => 'GIORNI';

  @override
  String get hoursLabel => 'ORE';

  @override
  String get minutesLabel => 'MIN';

  @override
  String get secondsLabel => 'SEC';

  @override
  String get adventCalendarTitle => 'Calendario dell\'Avvento';

  @override
  String get adventTodayReady => 'La casella di oggi ti aspetta';

  @override
  String get adventOpensDec1 => 'Si apre il 1° dicembre';

  @override
  String adventProgress(int opened, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      opened,
      locale: localeName,
      other: 'caselle aperte',
      one: 'casella aperta',
    );
    return '$opened/$total $_temp0';
  }

  @override
  String adventDayTitle(int day) {
    return 'Giorno $day';
  }

  @override
  String get adventSetWallpaper => 'Imposta come sfondo';

  @override
  String get adventPlayMiniGame => 'Gioca al minigioco di oggi';

  @override
  String get adventWallpaperComingSoon =>
      'Gli sfondi arriveranno presto — aggiungi prima le tue foto dell\'Avvento.';

  @override
  String get adventMiniGameComingSoon =>
      'I minigiochi arriveranno in un prossimo aggiornamento!';

  @override
  String adventShareText(int day) {
    return 'Giorno $day del mio conto alla rovescia del Calendario dell\'Avvento verso Natale! 🎄🎁';
  }

  @override
  String adventTreeDaysUntilChristmas(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'giorni',
      one: 'giorno',
    );
    return '$days $_temp0 a Natale';
  }

  @override
  String adventTreeDoorOpenToday(int day) {
    return 'La casella $day è aperta';
  }

  @override
  String get merryChristmas => 'Buon Natale!';

  @override
  String get merryChristmasSubtitle =>
      'Ti auguriamo una giornata piena di gioia. Ci vediamo il prossimo anno!';

  @override
  String get musicTitle => 'Musica di Natale';

  @override
  String get musicLoadError =>
      'Impossibile caricare la playlist. Controlla la connessione e riprova.';

  @override
  String get musicEmptyPlaylist =>
      'Nessuna playlist configurata ancora.\nAggiungi i tuoi MP3 e l\'URL del JSON della playlist in RemoteConfig.';

  @override
  String get musicNothingPlaying => 'Nessuna riproduzione in corso';

  @override
  String get wishlistTitle => 'Lista Preparativi di Natale';

  @override
  String wishlistSortedProgress(int bought, int total) {
    return '$bought/$total completati';
  }

  @override
  String get wishlistFilterAll => 'Tutti';

  @override
  String get wishlistEmptyNone =>
      'Ancora nulla qui — tocca + per aggiungere un regalo, un\'attività o un promemoria 🎄';

  @override
  String get wishlistEmptyFiltered =>
      'Nessun elemento corrisponde a questo filtro';

  @override
  String get wishlistEditGift => 'Modifica elemento';

  @override
  String get wishlistAddGift => 'Aggiungi alla lista';

  @override
  String get wishlistFieldRecipient => 'Destinatario';

  @override
  String get wishlistFieldGiftName => 'Regalo';

  @override
  String get wishlistFieldPrice => 'Prezzo (facoltativo)';

  @override
  String get wishlistFieldPriceInvalid => 'Inserisci un prezzo valido';

  @override
  String get wishlistFieldLink => 'Link (facoltativo)';

  @override
  String get prepFieldTitle => 'Attività';

  @override
  String get prepFieldNotes => 'Note (facoltativo)';

  @override
  String get prepCategoryGifts => 'Regali';

  @override
  String get prepCategoryShopping => 'Spesa';

  @override
  String get prepCategoryBaking => 'Dolci';

  @override
  String get prepCategoryDecoration => 'Decorazioni';

  @override
  String get prepCategoryCards => 'Biglietti';

  @override
  String get prepCategoryPhotos => 'Foto';

  @override
  String get personalizationTitle => 'Personalizzazione';

  @override
  String get personalizationBackgroundScene => 'Scena di sfondo';

  @override
  String get personalizationBackgroundFootnote =>
      'Le scene illustrate complete arriveranno presto — per ora ogni scelta tinge il cielo notturno.';

  @override
  String get personalizationColorTheme => 'Tema colore del conto alla rovescia';

  @override
  String get personalizationDisplayStyle => 'Stile del conto alla rovescia';

  @override
  String get personalizationSnowDensity => 'Densità della neve';

  @override
  String get personalizationReduceMotionSection =>
      'Riduci movimento / risparmio batteria';

  @override
  String get personalizationPauseAnimation =>
      'Metti in pausa l\'animazione di sfondo';

  @override
  String get personalizationPauseAnimationSubtitle =>
      'Blocca neve e luci scintillanti al primo fotogramma';

  @override
  String get sceneSantaReindeer => '🎅 Babbo Natale e renne';

  @override
  String get sceneDecoratedTree => '🎄 Albero decorato';

  @override
  String get sceneFireplace => '🔥 Camino';

  @override
  String get sceneSnowman => '⛄ Pupazzo di neve';

  @override
  String get sceneSnowyLandscape => '🏔️ Paesaggio innevato';

  @override
  String get sceneAurora => '🌌 Aurora boreale';

  @override
  String get styleModern => 'Moderno';

  @override
  String get styleClassic => 'Classico';

  @override
  String get styleMinimal => 'Minimale';

  @override
  String get styleFestive => 'Festivo';

  @override
  String get densityOff => 'Disattivata';

  @override
  String get densityLight => 'Leggera';

  @override
  String get densityMedium => 'Media';

  @override
  String get densityHeavy => 'Intensa';

  @override
  String get widgetsGalleryTitle => 'Widget per la schermata Home';

  @override
  String get widgetsSectionDesigns => 'Design del widget';

  @override
  String get widgetsSectionDesignsSubtitle =>
      'Scegli una dimensione quando aggiungi il widget dalla schermata Home. Tutte le dimensioni restano sincronizzate automaticamente.';

  @override
  String get widgetsHowToAddTitle => 'Come aggiungerlo manualmente';

  @override
  String get widgetsStep1Title => 'Tieni premuto sulla schermata Home';

  @override
  String get widgetsStep1Desc =>
      'Tocca e tieni premuta un\'area vuota finché le icone non iniziano a muoversi o appare un menu.';

  @override
  String get widgetsStep2Title => 'Tocca \"Widget\" (o il pulsante +)';

  @override
  String get widgetsStep2Desc =>
      'Cerca Conto alla Rovescia di Natale nell\'elenco dei widget disponibili.';

  @override
  String get widgetsStep3Title => 'Scegli una dimensione e posizionalo';

  @override
  String get widgetsStep3Desc =>
      'Trascina il widget sulla schermata Home, poi tocca fuori per terminare.';

  @override
  String get widgetsAdLoading =>
      'Caricamento dell\'annuncio con premio — riprova tra un momento.';

  @override
  String get widgetsWatchAdButton =>
      'Guarda l\'annuncio per aggiungere il widget';

  @override
  String get widgetsSeeHowButton => 'Guarda come aggiungerlo qui sotto';

  @override
  String get widgetNotConfigured =>
      'Apri l\'app per configurare il tuo conto alla rovescia';

  @override
  String get widgetSkinTreeName => 'Albero di Natale';

  @override
  String get widgetSkinWreathName => 'Ghirlanda e Candele';

  @override
  String get widgetSkinSnowmanName => 'Pupazzo di Neve Festivo';

  @override
  String get widgetSkinSleighName => 'La Slitta di Babbo Natale';

  @override
  String get widgetSkinGingerbreadName => 'Casetta di Pan di Zenzero';

  @override
  String get widgetSkinAuroraName => 'Aurora Notturna';

  @override
  String get widgetSkinTreeTagline => 'Luce, pace e calore della casa';

  @override
  String get widgetSkinWreathTagline => 'Calore in ogni angolo';

  @override
  String get widgetSkinSnowmanTagline => 'Cioccolata calda e risate';

  @override
  String get widgetSkinSleighTagline => 'Il Polo Nord si sta preparando';

  @override
  String get widgetSkinGingerbreadTagline => 'Cannella, miele e felicità';

  @override
  String get widgetSkinAuroraTagline => 'Magia sotto le stelle';

  @override
  String get widgetSizeSmallLabel => 'Piccolo (2x2)';

  @override
  String get widgetSizeWideLabel => 'Medio (4x2)';

  @override
  String get widgetsPreviewDaysToGo => 'giorni mancanti';

  @override
  String widgetsPreviewDaysHours(int hours) {
    return 'giorni, $hours ore';
  }

  @override
  String get settingsTitle => 'Impostazioni';

  @override
  String get shareLabel => 'Condividi';

  @override
  String get saveLabel => 'Salva';

  @override
  String get formFieldRequired => 'Obbligatorio';

  @override
  String comingSoon(String title) {
    return '$title — in arrivo';
  }

  @override
  String get navCountdown => 'Conto alla rovescia';

  @override
  String get navAdvent => 'Avvento';

  @override
  String get navMusic => 'Musica';

  @override
  String get navWishlist => 'Preparativi';

  @override
  String get onboardingReminderTitle => 'Quando vuoi essere avvisato?';

  @override
  String get onboardingReminderSubtitle =>
      'A dicembre ti invieremo un piccolo promemoria al giorno, così non ti perderai mai la casella di oggi.';

  @override
  String get onboardingContinue => 'Continua';

  @override
  String get onboardingNotifTitle => 'Resta aggiornato';

  @override
  String get onboardingNotifSubtitle =>
      'Attiva le notifiche per ricevere il promemoria giornaliero dell\'Avvento. Puoi cambiarlo in qualsiasi momento nelle Impostazioni.';

  @override
  String get onboardingAllow => 'Consenti notifiche';

  @override
  String get onboardingSkip => 'Non ora';

  @override
  String get settingsSectionLanguage => 'Lingua';

  @override
  String get settingsLanguageSystemDefault => 'Lingua di sistema';

  @override
  String get settingsSectionNotifications => 'Notifiche';

  @override
  String get settingsAdventReminderTitle =>
      'Promemoria della casella dell\'Avvento';

  @override
  String get settingsAdventReminderSubtitle =>
      'Una notifica al giorno durante dicembre';

  @override
  String get settingsReminderTimeLabel => 'Orario del promemoria';

  @override
  String get settingsSectionSound => 'Suono';

  @override
  String get settingsSoundToggleTitle => 'Suoni dell\'app';

  @override
  String get settingsSoundToggleSubtitle =>
      'Campanelli e suoni di festa in tutta l\'app';

  @override
  String get settingsSectionAppearance => 'Aspetto';

  @override
  String get settingsAppearanceSubtitle =>
      'Sfondo, colori, densità di neve e altro';

  @override
  String get settingsSectionWidgets => 'Widget per la schermata Home';

  @override
  String get settingsWidgetsSubtitle =>
      'Sfoglia e aggiungi il widget del conto alla rovescia alla schermata Home';

  @override
  String get settingsSectionAbout => 'Informazioni';

  @override
  String get settingsVersionLabel => 'Versione';

  @override
  String get settingsRateApp => 'Valuta l\'app';

  @override
  String countdownShareText(int days, String label) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Mancano $days giorni',
      one: 'Manca 1 giorno',
    );
    return '$_temp0 a $label! 🎄 #ChristmasCountdown';
  }

  @override
  String shareDownloadCta(String url) {
    return 'Provala anche tu: $url';
  }

  @override
  String get settingsShareApp => 'Condividi l\'app';

  @override
  String settingsShareAppMessage(int year, String packageName) {
    return 'Sto contando i giorni al Natale $year con questa app 🎄 https://play.google.com/store/apps/details?id=$packageName';
  }

  @override
  String get settingsPrivacyPolicy => 'Informativa sulla privacy';

  @override
  String get settingsTermsOfService => 'Termini di servizio';

  @override
  String get settingsContactSupport => 'Contatta il supporto';
}
