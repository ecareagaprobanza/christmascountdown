// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'Contagem Regressiva de Natal';

  @override
  String get christmasDay => 'Dia de Natal';

  @override
  String get christmasEve => 'Véspera de Natal';

  @override
  String get untilChristmasDay => 'Até o Dia de Natal';

  @override
  String get untilChristmasEve => 'Até a Véspera de Natal';

  @override
  String daysUntilChristmasYear(int year) {
    return 'Dias até o Natal $year';
  }

  @override
  String daysUntilChristmasEveYear(int year) {
    return 'Dias até a Véspera de Natal $year';
  }

  @override
  String get daysLabel => 'DIAS';

  @override
  String get hoursLabel => 'HORAS';

  @override
  String get minutesLabel => 'MIN';

  @override
  String get secondsLabel => 'SEG';

  @override
  String get adventCalendarTitle => 'Calendário do Advento';

  @override
  String get adventTodayReady => 'A portinha de hoje está à sua espera';

  @override
  String get adventOpensDec1 => 'Abre em 1º de dezembro';

  @override
  String adventProgress(int opened, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      opened,
      locale: localeName,
      other: 'dias',
      one: 'dia',
    );
    return '$opened/$total $_temp0 desbloqueados';
  }

  @override
  String adventDayTitle(int day) {
    return 'Dia $day';
  }

  @override
  String get adventSetWallpaper => 'Definir como papel de parede';

  @override
  String get adventPlayMiniGame => 'Jogar o minijogo de hoje';

  @override
  String get adventWallpaperComingSoon =>
      'Os papéis de parede chegam em breve — adicione primeiro suas fotos do Advento.';

  @override
  String get adventMiniGameComingSoon =>
      'Os minijogos chegam em uma futura atualização!';

  @override
  String adventShareText(int day) {
    return 'Dia $day da minha contagem regressiva do Calendário do Advento para o Natal! 🎄🎁';
  }

  @override
  String adventTreeDaysUntilChristmas(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'dias',
      one: 'dia',
    );
    return '$days $_temp0 até o Natal';
  }

  @override
  String adventTreeDoorOpenToday(int day) {
    return 'A janelinha $day está aberta';
  }

  @override
  String get merryChristmas => 'Feliz Natal!';

  @override
  String get merryChristmasSubtitle =>
      'Desejamos um dia muito feliz. Até o ano que vem!';

  @override
  String get musicTitle => 'Música de Natal';

  @override
  String get musicLoadError =>
      'Não foi possível carregar a playlist. Verifique sua conexão e tente novamente.';

  @override
  String get musicEmptyPlaylist =>
      'Nenhuma playlist configurada ainda.\nAdicione seus MP3s hospedados e a URL do JSON da playlist no RemoteConfig.';

  @override
  String get musicNothingPlaying => 'Nada tocando agora';

  @override
  String get wishlistTitle => 'Lista de Preparativos de Natal';

  @override
  String wishlistSortedProgress(int bought, int total) {
    return '$bought/$total concluídos';
  }

  @override
  String get wishlistFilterAll => 'Todos';

  @override
  String get wishlistEmptyNone =>
      'Nada por aqui ainda — toque em + para adicionar um presente, tarefa ou lembrete 🎄';

  @override
  String get wishlistEmptyFiltered => 'Nada corresponde a este filtro';

  @override
  String get wishlistEditGift => 'Editar item';

  @override
  String get wishlistAddGift => 'Adicionar à lista';

  @override
  String get wishlistFieldRecipient => 'Destinatário';

  @override
  String get wishlistFieldGiftName => 'Presente';

  @override
  String get wishlistFieldPrice => 'Preço (opcional)';

  @override
  String get wishlistFieldPriceInvalid => 'Insira um preço válido';

  @override
  String get wishlistFieldLink => 'Link (opcional)';

  @override
  String get prepFieldTitle => 'Tarefa';

  @override
  String get prepFieldNotes => 'Notas (opcional)';

  @override
  String get prepCategoryGifts => 'Presentes';

  @override
  String get prepCategoryShopping => 'Compras';

  @override
  String get prepCategoryBaking => 'Confeitaria';

  @override
  String get prepCategoryDecoration => 'Decoração';

  @override
  String get prepCategoryCards => 'Cartões';

  @override
  String get prepCategoryPhotos => 'Fotos';

  @override
  String get personalizationTitle => 'Personalização';

  @override
  String get personalizationBackgroundScene => 'Cenário de fundo';

  @override
  String get personalizationBackgroundFootnote =>
      'Cenários totalmente ilustrados chegam em breve — por enquanto, cada opção apenas tinge o céu noturno.';

  @override
  String get personalizationColorTheme => 'Tema de cor da contagem regressiva';

  @override
  String get personalizationDisplayStyle =>
      'Estilo de exibição da contagem regressiva';

  @override
  String get personalizationSnowDensity => 'Densidade de neve';

  @override
  String get personalizationReduceMotionSection =>
      'Reduzir movimento / economia de bateria';

  @override
  String get personalizationPauseAnimation => 'Pausar animação de fundo';

  @override
  String get personalizationPauseAnimationSubtitle =>
      'Congela a neve e as luzes cintilantes no primeiro quadro';

  @override
  String get sceneSantaReindeer => '🎅 Papai Noel e renas';

  @override
  String get sceneDecoratedTree => '🎄 Árvore decorada';

  @override
  String get sceneFireplace => '🔥 Lareira';

  @override
  String get sceneSnowman => '⛄ Boneco de neve';

  @override
  String get sceneSnowyLandscape => '🏔️ Paisagem nevada';

  @override
  String get sceneAurora => '🌌 Aurora boreal';

  @override
  String get styleModern => 'Moderno';

  @override
  String get styleClassic => 'Clássico';

  @override
  String get styleMinimal => 'Minimalista';

  @override
  String get styleFestive => 'Festivo';

  @override
  String get densityOff => 'Desativada';

  @override
  String get densityLight => 'Leve';

  @override
  String get densityMedium => 'Média';

  @override
  String get densityHeavy => 'Intensa';

  @override
  String get widgetsGalleryTitle => 'Widgets de Tela Inicial';

  @override
  String get widgetsSectionDesigns => 'Modelos de widget';

  @override
  String get widgetsSectionDesignsSubtitle =>
      'Escolha um tamanho ao adicionar o widget pela sua tela inicial. Todos os tamanhos ficam sincronizados automaticamente.';

  @override
  String get widgetsHowToAddTitle => 'Como adicionar manualmente';

  @override
  String get widgetsStep1Title => 'Toque e segure na tela inicial';

  @override
  String get widgetsStep1Desc =>
      'Toque e segure em uma área vazia até os ícones começarem a balançar ou um menu aparecer.';

  @override
  String get widgetsStep2Title => 'Toque em \"Widgets\" (ou no botão +)';

  @override
  String get widgetsStep2Desc =>
      'Procure por Contagem Regressiva de Natal na lista de widgets disponíveis.';

  @override
  String get widgetsStep3Title => 'Escolha um tamanho e posicione';

  @override
  String get widgetsStep3Desc =>
      'Arraste o widget para a tela inicial e toque fora dele para concluir.';

  @override
  String get widgetsAdLoading =>
      'Carregando seu anúncio com recompensa — tente novamente em instantes.';

  @override
  String get widgetsWatchAdButton => 'Assistir anúncio para adicionar o widget';

  @override
  String get widgetsSeeHowButton => 'Ver como adicionar abaixo';

  @override
  String get widgetNotConfigured =>
      'Abra o app para configurar sua contagem regressiva';

  @override
  String get widgetSkinTreeName => 'Árvore de Natal';

  @override
  String get widgetSkinWreathName => 'Grinalda e Velas';

  @override
  String get widgetSkinSnowmanName => 'Boneco de Neve Festivo';

  @override
  String get widgetSkinSleighName => 'O Trenó do Papai Noel';

  @override
  String get widgetSkinGingerbreadName => 'Casinha de Gengibre';

  @override
  String get widgetSkinAuroraName => 'Aurora Noturna';

  @override
  String get widgetSkinTreeTagline => 'Luz, paz e aconchego do lar';

  @override
  String get widgetSkinWreathTagline => 'Calor em cada cantinho';

  @override
  String get widgetSkinSnowmanTagline => 'Chocolate quente e risadas';

  @override
  String get widgetSkinSleighTagline => 'O Polo Norte está se preparando';

  @override
  String get widgetSkinGingerbreadTagline => 'Canela, mel e felicidade';

  @override
  String get widgetSkinAuroraTagline => 'Magia sob as estrelas';

  @override
  String get widgetSizeSmallLabel => 'Pequeno (2x2)';

  @override
  String get widgetSizeWideLabel => 'Médio (4x2)';

  @override
  String get widgetsPreviewDaysToGo => 'dias restantes';

  @override
  String widgetsPreviewDaysHours(int hours) {
    return 'dias, $hours h';
  }

  @override
  String get settingsTitle => 'Ajustes';

  @override
  String get shareLabel => 'Compartilhar';

  @override
  String get saveLabel => 'Salvar';

  @override
  String get formFieldRequired => 'Obrigatório';

  @override
  String comingSoon(String title) {
    return '$title — em breve';
  }

  @override
  String get navCountdown => 'Contagem';

  @override
  String get navAdvent => 'Advento';

  @override
  String get navMusic => 'Música';

  @override
  String get navWishlist => 'Preparativos';

  @override
  String get onboardingReminderTitle => 'Quando devemos te lembrar?';

  @override
  String get onboardingReminderSubtitle =>
      'Vamos enviar um lembrete por dia em dezembro para você nunca perder a portinha de hoje.';

  @override
  String get onboardingContinue => 'Continuar';

  @override
  String get onboardingNotifTitle => 'Fique por dentro';

  @override
  String get onboardingNotifSubtitle =>
      'Ative as notificações para receber esse lembrete diário do advento. Você pode mudar isso a qualquer momento em Ajustes.';

  @override
  String get onboardingAllow => 'Permitir notificações';

  @override
  String get onboardingSkip => 'Agora não';

  @override
  String get settingsSectionLanguage => 'Idioma';

  @override
  String get settingsLanguageSystemDefault => 'Idioma do sistema';

  @override
  String get settingsSectionNotifications => 'Notificações';

  @override
  String get settingsAdventReminderTitle => 'Lembrete da portinha do advento';

  @override
  String get settingsAdventReminderSubtitle =>
      'Uma notificação por dia durante dezembro';

  @override
  String get settingsReminderTimeLabel => 'Horário do lembrete';

  @override
  String get settingsSectionSound => 'Som';

  @override
  String get settingsSoundToggleTitle => 'Sons do app';

  @override
  String get settingsSoundToggleSubtitle =>
      'Sinos e sons de celebração em todo o app';

  @override
  String get settingsSectionAppearance => 'Aparência';

  @override
  String get settingsAppearanceSubtitle =>
      'Cenário de fundo, cores, densidade de neve e mais';

  @override
  String get settingsSectionWidgets => 'Widgets de tela inicial';

  @override
  String get settingsWidgetsSubtitle =>
      'Explore e adicione o widget da contagem regressiva à sua tela inicial';

  @override
  String get settingsSectionAbout => 'Sobre';

  @override
  String get settingsVersionLabel => 'Versão';

  @override
  String get settingsRateApp => 'Avaliar o app';

  @override
  String countdownShareText(int days, String label) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Faltam $days dias',
      one: 'Falta 1 dia',
    );
    return '$_temp0 até $label! 🎄 #ChristmasCountdown';
  }

  @override
  String shareDownloadCta(String url) {
    return 'Experimenta também: $url';
  }

  @override
  String get settingsShareApp => 'Compartilhar o app';

  @override
  String settingsShareAppMessage(int year, String packageName) {
    return 'Contando os dias para o Natal $year com este app 🎄 https://play.google.com/store/apps/details?id=$packageName';
  }

  @override
  String get settingsPrivacyPolicy => 'Política de privacidade';

  @override
  String get settingsTermsOfService => 'Termos de serviço';

  @override
  String get settingsContactSupport => 'Contatar suporte';
}
