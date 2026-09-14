// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Christmas Countdown';

  @override
  String get christmasDay => 'Christmas Day';

  @override
  String get christmasEve => 'Christmas Eve';

  @override
  String get untilChristmasDay => 'Until Christmas Day';

  @override
  String get untilChristmasEve => 'Until Christmas Eve';

  @override
  String daysUntilChristmasYear(int year) {
    return 'Days until Christmas $year';
  }

  @override
  String daysUntilChristmasEveYear(int year) {
    return 'Days until Christmas Eve $year';
  }

  @override
  String get daysLabel => 'DAYS';

  @override
  String get hoursLabel => 'HRS';

  @override
  String get minutesLabel => 'MIN';

  @override
  String get secondsLabel => 'SEC';

  @override
  String get adventCalendarTitle => 'Advent Calendar';

  @override
  String get adventTodayReady => 'Today\'s door is waiting for you';

  @override
  String get adventOpensDec1 => 'Opens December 1st';

  @override
  String adventProgress(int opened, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      opened,
      locale: localeName,
      other: 'days',
      one: 'day',
    );
    return '$opened/$total $_temp0 unlocked';
  }

  @override
  String adventDayTitle(int day) {
    return 'Day $day';
  }

  @override
  String get adventSetWallpaper => 'Set as Wallpaper';

  @override
  String get adventPlayMiniGame => 'Play today\'s mini-game';

  @override
  String get adventWallpaperComingSoon =>
      'Wallpaper photos coming soon — add your Advent photography first.';

  @override
  String get adventMiniGameComingSoon =>
      'Mini-games are coming in a future update!';

  @override
  String adventShareText(int day) {
    return 'Day $day of my Advent Calendar countdown to Christmas! 🎄🎁';
  }

  @override
  String adventTreeDaysUntilChristmas(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'days',
      one: 'day',
    );
    return '$days $_temp0 until Christmas';
  }

  @override
  String adventTreeDoorOpenToday(int day) {
    return 'Door $day is open';
  }

  @override
  String get merryChristmas => 'Merry Christmas!';

  @override
  String get merryChristmasSubtitle =>
      'Wishing you a joyful day. See you next year!';

  @override
  String get musicTitle => 'Christmas Music';

  @override
  String get musicLoadError =>
      'Couldn\'t load the playlist. Check your connection and try again.';

  @override
  String get musicEmptyPlaylist =>
      'No playlist configured yet.\nAdd your hosted MP3s + playlist JSON URL in RemoteConfig.';

  @override
  String get musicNothingPlaying => 'Nothing playing';

  @override
  String get wishlistTitle => 'Christmas Prep List';

  @override
  String wishlistSortedProgress(int bought, int total) {
    return '$bought/$total done';
  }

  @override
  String get wishlistFilterAll => 'All';

  @override
  String get wishlistEmptyNone =>
      'Nothing here yet — tap + to add a gift, task, or reminder 🎄';

  @override
  String get wishlistEmptyFiltered => 'Nothing matches this filter';

  @override
  String get wishlistEditGift => 'Edit item';

  @override
  String get wishlistAddGift => 'Add to Prep List';

  @override
  String get wishlistFieldRecipient => 'Recipient';

  @override
  String get wishlistFieldGiftName => 'Gift';

  @override
  String get wishlistFieldPrice => 'Price (optional)';

  @override
  String get wishlistFieldPriceInvalid => 'Enter a valid price';

  @override
  String get wishlistFieldLink => 'Link (optional)';

  @override
  String get prepFieldTitle => 'Task';

  @override
  String get prepFieldNotes => 'Notes (optional)';

  @override
  String get prepCategoryGifts => 'Gifts';

  @override
  String get prepCategoryShopping => 'Shopping';

  @override
  String get prepCategoryBaking => 'Baking';

  @override
  String get prepCategoryDecoration => 'Decoration';

  @override
  String get prepCategoryCards => 'Cards';

  @override
  String get prepCategoryPhotos => 'Photos';

  @override
  String get personalizationTitle => 'Personalization';

  @override
  String get personalizationBackgroundScene => 'Background scene';

  @override
  String get personalizationBackgroundFootnote =>
      'Full illustrated scenes are coming soon — for now each choice tints the night sky.';

  @override
  String get personalizationColorTheme => 'Countdown color theme';

  @override
  String get personalizationDisplayStyle => 'Countdown display style';

  @override
  String get personalizationSnowDensity => 'Snow density';

  @override
  String get personalizationReduceMotionSection =>
      'Reduce motion / battery saver';

  @override
  String get personalizationPauseAnimation => 'Pause background animation';

  @override
  String get personalizationPauseAnimationSubtitle =>
      'Freezes snow and twinkle lights on their first frame';

  @override
  String get sceneSantaReindeer => '🎅 Santa & Reindeer';

  @override
  String get sceneDecoratedTree => '🎄 Decorated Tree';

  @override
  String get sceneFireplace => '🔥 Fireplace';

  @override
  String get sceneSnowman => '⛄ Snowman';

  @override
  String get sceneSnowyLandscape => '🏔️ Snowy Landscape';

  @override
  String get sceneAurora => '🌌 Aurora';

  @override
  String get styleModern => 'Modern';

  @override
  String get styleClassic => 'Classic';

  @override
  String get styleMinimal => 'Minimal';

  @override
  String get styleFestive => 'Festive';

  @override
  String get densityOff => 'Off';

  @override
  String get densityLight => 'Light';

  @override
  String get densityMedium => 'Medium';

  @override
  String get densityHeavy => 'Heavy';

  @override
  String get widgetsGalleryTitle => 'Home Screen Widgets';

  @override
  String get widgetsSectionDesigns => 'Widget designs';

  @override
  String get widgetsSectionDesignsSubtitle =>
      'Pick a size when you add the widget from your home screen. All sizes stay in sync automatically.';

  @override
  String get widgetsHowToAddTitle => 'How to add it manually';

  @override
  String get widgetsStep1Title => 'Long-press your home screen';

  @override
  String get widgetsStep1Desc =>
      'Touch and hold any empty area until the icons start to jiggle or a menu appears.';

  @override
  String get widgetsStep2Title => 'Tap \"Widgets\" (or the + button)';

  @override
  String get widgetsStep2Desc =>
      'Look for Christmas Countdown in the list of available widgets.';

  @override
  String get widgetsStep3Title => 'Choose a size and place it';

  @override
  String get widgetsStep3Desc =>
      'Drag the widget onto your home screen, then tap outside it to finish.';

  @override
  String get widgetsAdLoading =>
      'Loading your reward ad — try again in a moment.';

  @override
  String get widgetsWatchAdButton => 'Watch ad to add widget';

  @override
  String get widgetsSeeHowButton => 'See how to add it below';

  @override
  String get widgetNotConfigured => 'Open the app to set up your countdown';

  @override
  String get widgetSkinTreeName => 'Christmas Tree';

  @override
  String get widgetSkinWreathName => 'Wreath & Candles';

  @override
  String get widgetSkinSnowmanName => 'Festive Snowman';

  @override
  String get widgetSkinSleighName => 'Santa\'s Sleigh';

  @override
  String get widgetSkinGingerbreadName => 'Gingerbread House';

  @override
  String get widgetSkinAuroraName => 'Night Aurora';

  @override
  String get widgetSkinTreeTagline => 'Light, peace, and home';

  @override
  String get widgetSkinWreathTagline => 'Warmth in every corner';

  @override
  String get widgetSkinSnowmanTagline => 'Hot cocoa & laughter';

  @override
  String get widgetSkinSleighTagline => 'The North Pole is getting ready';

  @override
  String get widgetSkinGingerbreadTagline => 'Cinnamon, honey, happiness';

  @override
  String get widgetSkinAuroraTagline => 'Magic under the stars';

  @override
  String get widgetSizeSmallLabel => 'Small (2x2)';

  @override
  String get widgetSizeWideLabel => 'Wide (4x2)';

  @override
  String get widgetsPreviewDaysToGo => 'days to go';

  @override
  String widgetsPreviewDaysHours(int hours) {
    return 'days, $hours hrs';
  }

  @override
  String get settingsTitle => 'Settings';

  @override
  String get shareLabel => 'Share';

  @override
  String get saveLabel => 'Save';

  @override
  String get formFieldRequired => 'Required';

  @override
  String comingSoon(String title) {
    return '$title — coming soon';
  }

  @override
  String get navCountdown => 'Countdown';

  @override
  String get navAdvent => 'Advent';

  @override
  String get navMusic => 'Music';

  @override
  String get navWishlist => 'Prep List';

  @override
  String get onboardingReminderTitle => 'When should we remind you?';

  @override
  String get onboardingReminderSubtitle =>
      'We\'ll send one gentle nudge a day in December so you never miss opening today\'s advent door.';

  @override
  String get onboardingContinue => 'Continue';

  @override
  String get onboardingNotifTitle => 'Stay in the loop';

  @override
  String get onboardingNotifSubtitle =>
      'Turn on notifications to get that daily advent reminder. You can change this anytime in Settings.';

  @override
  String get onboardingAllow => 'Allow notifications';

  @override
  String get onboardingSkip => 'Not now';

  @override
  String get settingsSectionLanguage => 'Language';

  @override
  String get settingsLanguageSystemDefault => 'System default';

  @override
  String get settingsSectionNotifications => 'Notifications';

  @override
  String get settingsAdventReminderTitle => 'Advent door reminder';

  @override
  String get settingsAdventReminderSubtitle =>
      'One notification a day during December';

  @override
  String get settingsReminderTimeLabel => 'Reminder time';

  @override
  String get settingsSectionSound => 'Sound';

  @override
  String get settingsSoundToggleTitle => 'App sounds';

  @override
  String get settingsSoundToggleSubtitle =>
      'Chimes and celebration sounds across the app';

  @override
  String get settingsSectionAppearance => 'Appearance';

  @override
  String get settingsAppearanceSubtitle =>
      'Background scene, colors, snow density and more';

  @override
  String get settingsSectionWidgets => 'Home screen widgets';

  @override
  String get settingsWidgetsSubtitle =>
      'Browse and add the countdown widget to your home screen';

  @override
  String get settingsSectionAbout => 'About';

  @override
  String get settingsVersionLabel => 'Version';

  @override
  String get settingsRateApp => 'Rate this app';

  @override
  String countdownShareText(int days, String label) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days',
      one: '$days day',
    );
    return '$_temp0 until $label! 🎄 #ChristmasCountdown';
  }

  @override
  String shareDownloadCta(String url) {
    return 'Try it yourself: $url';
  }

  @override
  String get settingsShareApp => 'Share this app';

  @override
  String settingsShareAppMessage(int year, String packageName) {
    return 'Counting down to Christmas $year with this app 🎄 https://play.google.com/store/apps/details?id=$packageName';
  }

  @override
  String get settingsPrivacyPolicy => 'Privacy policy';

  @override
  String get settingsTermsOfService => 'Terms of service';

  @override
  String get settingsContactSupport => 'Contact support';
}
