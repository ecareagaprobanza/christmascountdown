// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Cuenta Atrás Navideña';

  @override
  String get christmasDay => 'Día de Navidad';

  @override
  String get christmasEve => 'Nochebuena';

  @override
  String get untilChristmasDay => 'Faltan para el Día de Navidad';

  @override
  String get untilChristmasEve => 'Faltan para Nochebuena';

  @override
  String daysUntilChristmasYear(int year) {
    return 'Días para Navidad $year';
  }

  @override
  String daysUntilChristmasEveYear(int year) {
    return 'Días para Nochebuena $year';
  }

  @override
  String get daysLabel => 'DÍAS';

  @override
  String get hoursLabel => 'HORAS';

  @override
  String get minutesLabel => 'MIN';

  @override
  String get secondsLabel => 'SEG';

  @override
  String get adventCalendarTitle => 'Calendario de Adviento';

  @override
  String get adventTodayReady => 'La puerta de hoy te está esperando';

  @override
  String get adventOpensDec1 => 'Se abre el 1 de diciembre';

  @override
  String adventProgress(int opened, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      opened,
      locale: localeName,
      other: 'días',
      one: 'día',
    );
    return '$opened/$total $_temp0 desbloqueados';
  }

  @override
  String adventDayTitle(int day) {
    return 'Día $day';
  }

  @override
  String get adventSetWallpaper => 'Fijar como fondo de pantalla';

  @override
  String get adventPlayMiniGame => 'Jugar al minijuego de hoy';

  @override
  String get adventWallpaperComingSoon =>
      'Los fondos de pantalla llegarán pronto — añade primero tus fotos de Adviento.';

  @override
  String get adventMiniGameComingSoon =>
      '¡Los minijuegos llegarán en una futura actualización!';

  @override
  String adventShareText(int day) {
    return '¡Día $day de mi cuenta atrás del Calendario de Adviento hacia la Navidad! 🎄🎁';
  }

  @override
  String adventTreeDaysUntilChristmas(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'días',
      one: 'día',
    );
    return '$days $_temp0 para Navidad';
  }

  @override
  String adventTreeDoorOpenToday(int day) {
    return 'La puerta $day está abierta';
  }

  @override
  String get merryChristmas => '¡Feliz Navidad!';

  @override
  String get merryChristmasSubtitle =>
      'Te deseamos un día muy feliz. ¡Nos vemos el año que viene!';

  @override
  String get musicTitle => 'Música Navideña';

  @override
  String get musicLoadError =>
      'No se pudo cargar la lista de reproducción. Comprueba tu conexión e inténtalo de nuevo.';

  @override
  String get musicEmptyPlaylist =>
      'Todavía no hay lista de reproducción configurada.\nAñade tus MP3 y la URL del JSON de la lista en RemoteConfig.';

  @override
  String get musicNothingPlaying => 'Nada sonando ahora mismo';

  @override
  String get wishlistTitle => 'Lista de Preparativos Navideños';

  @override
  String wishlistSortedProgress(int bought, int total) {
    return '$bought/$total completados';
  }

  @override
  String get wishlistFilterAll => 'Todos';

  @override
  String get wishlistEmptyNone =>
      'Nada por aquí todavía — toca + para añadir un regalo, tarea o recordatorio 🎄';

  @override
  String get wishlistEmptyFiltered => 'Nada coincide con este filtro';

  @override
  String get wishlistEditGift => 'Editar elemento';

  @override
  String get wishlistAddGift => 'Añadir a la lista';

  @override
  String get wishlistFieldRecipient => 'Destinatario';

  @override
  String get wishlistFieldGiftName => 'Regalo';

  @override
  String get wishlistFieldPrice => 'Precio (opcional)';

  @override
  String get wishlistFieldPriceInvalid => 'Introduce un precio válido';

  @override
  String get wishlistFieldLink => 'Enlace (opcional)';

  @override
  String get prepFieldTitle => 'Tarea';

  @override
  String get prepFieldNotes => 'Notas (opcional)';

  @override
  String get prepCategoryGifts => 'Regalos';

  @override
  String get prepCategoryShopping => 'Compras';

  @override
  String get prepCategoryBaking => 'Repostería';

  @override
  String get prepCategoryDecoration => 'Decoración';

  @override
  String get prepCategoryCards => 'Tarjetas';

  @override
  String get prepCategoryPhotos => 'Fotos';

  @override
  String get personalizationTitle => 'Personalización';

  @override
  String get personalizationBackgroundScene => 'Escena de fondo';

  @override
  String get personalizationBackgroundFootnote =>
      'Las escenas ilustradas completas llegarán pronto — por ahora cada opción tiñe el cielo nocturno.';

  @override
  String get personalizationColorTheme => 'Tema de color de la cuenta atrás';

  @override
  String get personalizationDisplayStyle => 'Estilo de la cuenta atrás';

  @override
  String get personalizationSnowDensity => 'Densidad de nieve';

  @override
  String get personalizationReduceMotionSection =>
      'Reducir movimiento / ahorro de batería';

  @override
  String get personalizationPauseAnimation => 'Pausar animación de fondo';

  @override
  String get personalizationPauseAnimationSubtitle =>
      'Congela la nieve y las luces en su primer fotograma';

  @override
  String get sceneSantaReindeer => '🎅 Santa y renos';

  @override
  String get sceneDecoratedTree => '🎄 Árbol decorado';

  @override
  String get sceneFireplace => '🔥 Chimenea';

  @override
  String get sceneSnowman => '⛄ Muñeco de nieve';

  @override
  String get sceneSnowyLandscape => '🏔️ Paisaje nevado';

  @override
  String get sceneAurora => '🌌 Aurora boreal';

  @override
  String get styleModern => 'Moderno';

  @override
  String get styleClassic => 'Clásico';

  @override
  String get styleMinimal => 'Minimalista';

  @override
  String get styleFestive => 'Festivo';

  @override
  String get densityOff => 'Desactivada';

  @override
  String get densityLight => 'Ligera';

  @override
  String get densityMedium => 'Media';

  @override
  String get densityHeavy => 'Intensa';

  @override
  String get widgetsGalleryTitle => 'Widgets de Pantalla de Inicio';

  @override
  String get widgetsSectionDesigns => 'Diseños de widget';

  @override
  String get widgetsSectionDesignsSubtitle =>
      'Elige un tamaño al añadir el widget desde tu pantalla de inicio. Todos los tamaños se sincronizan automáticamente.';

  @override
  String get widgetsHowToAddTitle => 'Cómo añadirlo manualmente';

  @override
  String get widgetsStep1Title => 'Mantén pulsada la pantalla de inicio';

  @override
  String get widgetsStep1Desc =>
      'Toca y mantén pulsada cualquier zona vacía hasta que los iconos empiecen a moverse o aparezca un menú.';

  @override
  String get widgetsStep2Title => 'Toca \"Widgets\" (o el botón +)';

  @override
  String get widgetsStep2Desc =>
      'Busca Cuenta Atrás Navideña en la lista de widgets disponibles.';

  @override
  String get widgetsStep3Title => 'Elige un tamaño y colócalo';

  @override
  String get widgetsStep3Desc =>
      'Arrastra el widget a tu pantalla de inicio y luego toca fuera para terminar.';

  @override
  String get widgetsAdLoading =>
      'Cargando tu anuncio con recompensa — inténtalo de nuevo en un momento.';

  @override
  String get widgetsWatchAdButton => 'Ver anuncio para añadir el widget';

  @override
  String get widgetsSeeHowButton => 'Ver cómo añadirlo más abajo';

  @override
  String get widgetNotConfigured =>
      'Abre la app para configurar tu cuenta atrás';

  @override
  String get widgetSkinTreeName => 'Árbol de Navidad';

  @override
  String get widgetSkinWreathName => 'Corona y Velas';

  @override
  String get widgetSkinSnowmanName => 'Muñeco de Nieve Festivo';

  @override
  String get widgetSkinSleighName => 'Trineo de Santa';

  @override
  String get widgetSkinGingerbreadName => 'Casa de Jengibre';

  @override
  String get widgetSkinAuroraName => 'Aurora Nocturna';

  @override
  String get widgetSkinTreeTagline => 'Luz, paz y hogar';

  @override
  String get widgetSkinWreathTagline => 'Calidez en cada rincón';

  @override
  String get widgetSkinSnowmanTagline => 'Chocolate caliente y risas';

  @override
  String get widgetSkinSleighTagline => 'El Polo Norte se prepara';

  @override
  String get widgetSkinGingerbreadTagline => 'Canela, miel y felicidad';

  @override
  String get widgetSkinAuroraTagline => 'Magia bajo las estrellas';

  @override
  String get widgetSizeSmallLabel => 'Pequeño (2x2)';

  @override
  String get widgetSizeWideLabel => 'Mediano (4x2)';

  @override
  String get widgetsPreviewDaysToGo => 'días para llegar';

  @override
  String widgetsPreviewDaysHours(int hours) {
    return 'días, $hours hrs';
  }

  @override
  String get settingsTitle => 'Ajustes';

  @override
  String get shareLabel => 'Compartir';

  @override
  String get saveLabel => 'Guardar';

  @override
  String get formFieldRequired => 'Obligatorio';

  @override
  String comingSoon(String title) {
    return '$title — próximamente';
  }

  @override
  String get navCountdown => 'Cuenta atrás';

  @override
  String get navAdvent => 'Adviento';

  @override
  String get navMusic => 'Música';

  @override
  String get navWishlist => 'Preparativos';

  @override
  String get onboardingReminderTitle => '¿Cuándo quieres que te avisemos?';

  @override
  String get onboardingReminderSubtitle =>
      'Te enviaremos un pequeño aviso al día durante diciembre para que no te pierdas la puerta de hoy.';

  @override
  String get onboardingContinue => 'Continuar';

  @override
  String get onboardingNotifTitle => 'No te lo pierdas';

  @override
  String get onboardingNotifSubtitle =>
      'Activa las notificaciones para recibir ese aviso diario del adviento. Puedes cambiarlo cuando quieras en Ajustes.';

  @override
  String get onboardingAllow => 'Permitir notificaciones';

  @override
  String get onboardingSkip => 'Ahora no';

  @override
  String get settingsSectionLanguage => 'Idioma';

  @override
  String get settingsLanguageSystemDefault => 'Idioma del sistema';

  @override
  String get settingsSectionNotifications => 'Notificaciones';

  @override
  String get settingsAdventReminderTitle => 'Aviso de la puerta de adviento';

  @override
  String get settingsAdventReminderSubtitle =>
      'Una notificación al día durante diciembre';

  @override
  String get settingsReminderTimeLabel => 'Hora del aviso';

  @override
  String get settingsSectionSound => 'Sonido';

  @override
  String get settingsSoundToggleTitle => 'Sonidos de la app';

  @override
  String get settingsSoundToggleSubtitle =>
      'Campanillas y sonidos de celebración en toda la app';

  @override
  String get settingsSectionAppearance => 'Apariencia';

  @override
  String get settingsAppearanceSubtitle =>
      'Fondo, colores, densidad de nieve y más';

  @override
  String get settingsSectionWidgets => 'Widgets de pantalla de inicio';

  @override
  String get settingsWidgetsSubtitle =>
      'Explora y añade el widget de la cuenta atrás a tu pantalla de inicio';

  @override
  String get settingsSectionAbout => 'Acerca de';

  @override
  String get settingsVersionLabel => 'Versión';

  @override
  String get settingsRateApp => 'Valorar la app';

  @override
  String countdownShareText(int days, String label) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '¡Faltan $days días',
      one: '¡Falta 1 día',
    );
    return '$_temp0 para $label! 🎄 #ChristmasCountdown';
  }

  @override
  String shareDownloadCta(String url) {
    return 'Pruébala tú también: $url';
  }

  @override
  String get settingsShareApp => 'Compartir la app';

  @override
  String settingsShareAppMessage(int year, String packageName) {
    return 'Contando los días para la Navidad $year con esta app 🎄 https://play.google.com/store/apps/details?id=$packageName';
  }

  @override
  String get settingsPrivacyPolicy => 'Política de privacidad';

  @override
  String get settingsTermsOfService => 'Términos del servicio';

  @override
  String get settingsContactSupport => 'Contactar con soporte';
}
