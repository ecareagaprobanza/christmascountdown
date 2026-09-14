import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_it.dart';
import 'app_localizations_pt.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('it'),
    Locale('pt'),
  ];

  /// App name, shown as the logo lockup on the Main Countdown screen
  ///
  /// In en, this message translates to:
  /// **'Christmas Countdown'**
  String get appTitle;

  /// No description provided for @christmasDay.
  ///
  /// In en, this message translates to:
  /// **'Christmas Day'**
  String get christmasDay;

  /// No description provided for @christmasEve.
  ///
  /// In en, this message translates to:
  /// **'Christmas Eve'**
  String get christmasEve;

  /// No description provided for @untilChristmasDay.
  ///
  /// In en, this message translates to:
  /// **'Until Christmas Day'**
  String get untilChristmasDay;

  /// No description provided for @untilChristmasEve.
  ///
  /// In en, this message translates to:
  /// **'Until Christmas Eve'**
  String get untilChristmasEve;

  /// No description provided for @daysUntilChristmasYear.
  ///
  /// In en, this message translates to:
  /// **'Days until Christmas {year}'**
  String daysUntilChristmasYear(int year);

  /// No description provided for @daysUntilChristmasEveYear.
  ///
  /// In en, this message translates to:
  /// **'Days until Christmas Eve {year}'**
  String daysUntilChristmasEveYear(int year);

  /// No description provided for @daysLabel.
  ///
  /// In en, this message translates to:
  /// **'DAYS'**
  String get daysLabel;

  /// No description provided for @hoursLabel.
  ///
  /// In en, this message translates to:
  /// **'HRS'**
  String get hoursLabel;

  /// No description provided for @minutesLabel.
  ///
  /// In en, this message translates to:
  /// **'MIN'**
  String get minutesLabel;

  /// No description provided for @secondsLabel.
  ///
  /// In en, this message translates to:
  /// **'SEC'**
  String get secondsLabel;

  /// No description provided for @adventCalendarTitle.
  ///
  /// In en, this message translates to:
  /// **'Advent Calendar'**
  String get adventCalendarTitle;

  /// No description provided for @adventTodayReady.
  ///
  /// In en, this message translates to:
  /// **'Today\'s door is waiting for you'**
  String get adventTodayReady;

  /// No description provided for @adventOpensDec1.
  ///
  /// In en, this message translates to:
  /// **'Opens December 1st'**
  String get adventOpensDec1;

  /// No description provided for @adventProgress.
  ///
  /// In en, this message translates to:
  /// **'{opened}/{total} {opened, plural, one{day} other{days}} unlocked'**
  String adventProgress(int opened, int total);

  /// No description provided for @adventDayTitle.
  ///
  /// In en, this message translates to:
  /// **'Day {day}'**
  String adventDayTitle(int day);

  /// No description provided for @adventSetWallpaper.
  ///
  /// In en, this message translates to:
  /// **'Set as Wallpaper'**
  String get adventSetWallpaper;

  /// No description provided for @adventPlayMiniGame.
  ///
  /// In en, this message translates to:
  /// **'Play today\'s mini-game'**
  String get adventPlayMiniGame;

  /// No description provided for @adventWallpaperComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Wallpaper photos coming soon — add your Advent photography first.'**
  String get adventWallpaperComingSoon;

  /// No description provided for @adventMiniGameComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Mini-games are coming in a future update!'**
  String get adventMiniGameComingSoon;

  /// No description provided for @adventShareText.
  ///
  /// In en, this message translates to:
  /// **'Day {day} of my Advent Calendar countdown to Christmas! 🎄🎁'**
  String adventShareText(int day);

  /// No description provided for @adventTreeDaysUntilChristmas.
  ///
  /// In en, this message translates to:
  /// **'{days} {days, plural, one{day} other{days}} until Christmas'**
  String adventTreeDaysUntilChristmas(int days);

  /// No description provided for @adventTreeDoorOpenToday.
  ///
  /// In en, this message translates to:
  /// **'Door {day} is open'**
  String adventTreeDoorOpenToday(int day);

  /// No description provided for @merryChristmas.
  ///
  /// In en, this message translates to:
  /// **'Merry Christmas!'**
  String get merryChristmas;

  /// No description provided for @merryChristmasSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Wishing you a joyful day. See you next year!'**
  String get merryChristmasSubtitle;

  /// No description provided for @musicTitle.
  ///
  /// In en, this message translates to:
  /// **'Christmas Music'**
  String get musicTitle;

  /// No description provided for @musicLoadError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load the playlist. Check your connection and try again.'**
  String get musicLoadError;

  /// No description provided for @musicEmptyPlaylist.
  ///
  /// In en, this message translates to:
  /// **'No playlist configured yet.\nAdd your hosted MP3s + playlist JSON URL in RemoteConfig.'**
  String get musicEmptyPlaylist;

  /// No description provided for @musicNothingPlaying.
  ///
  /// In en, this message translates to:
  /// **'Nothing playing'**
  String get musicNothingPlaying;

  /// No description provided for @wishlistTitle.
  ///
  /// In en, this message translates to:
  /// **'Christmas Prep List'**
  String get wishlistTitle;

  /// No description provided for @wishlistSortedProgress.
  ///
  /// In en, this message translates to:
  /// **'{bought}/{total} done'**
  String wishlistSortedProgress(int bought, int total);

  /// No description provided for @wishlistFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get wishlistFilterAll;

  /// No description provided for @wishlistEmptyNone.
  ///
  /// In en, this message translates to:
  /// **'Nothing here yet — tap + to add a gift, task, or reminder 🎄'**
  String get wishlistEmptyNone;

  /// No description provided for @wishlistEmptyFiltered.
  ///
  /// In en, this message translates to:
  /// **'Nothing matches this filter'**
  String get wishlistEmptyFiltered;

  /// No description provided for @wishlistEditGift.
  ///
  /// In en, this message translates to:
  /// **'Edit item'**
  String get wishlistEditGift;

  /// No description provided for @wishlistAddGift.
  ///
  /// In en, this message translates to:
  /// **'Add to Prep List'**
  String get wishlistAddGift;

  /// No description provided for @wishlistFieldRecipient.
  ///
  /// In en, this message translates to:
  /// **'Recipient'**
  String get wishlistFieldRecipient;

  /// No description provided for @wishlistFieldGiftName.
  ///
  /// In en, this message translates to:
  /// **'Gift'**
  String get wishlistFieldGiftName;

  /// No description provided for @wishlistFieldPrice.
  ///
  /// In en, this message translates to:
  /// **'Price (optional)'**
  String get wishlistFieldPrice;

  /// No description provided for @wishlistFieldPriceInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid price'**
  String get wishlistFieldPriceInvalid;

  /// No description provided for @wishlistFieldLink.
  ///
  /// In en, this message translates to:
  /// **'Link (optional)'**
  String get wishlistFieldLink;

  /// No description provided for @prepFieldTitle.
  ///
  /// In en, this message translates to:
  /// **'Task'**
  String get prepFieldTitle;

  /// No description provided for @prepFieldNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes (optional)'**
  String get prepFieldNotes;

  /// No description provided for @prepCategoryGifts.
  ///
  /// In en, this message translates to:
  /// **'Gifts'**
  String get prepCategoryGifts;

  /// No description provided for @prepCategoryShopping.
  ///
  /// In en, this message translates to:
  /// **'Shopping'**
  String get prepCategoryShopping;

  /// No description provided for @prepCategoryBaking.
  ///
  /// In en, this message translates to:
  /// **'Baking'**
  String get prepCategoryBaking;

  /// No description provided for @prepCategoryDecoration.
  ///
  /// In en, this message translates to:
  /// **'Decoration'**
  String get prepCategoryDecoration;

  /// No description provided for @prepCategoryCards.
  ///
  /// In en, this message translates to:
  /// **'Cards'**
  String get prepCategoryCards;

  /// No description provided for @prepCategoryPhotos.
  ///
  /// In en, this message translates to:
  /// **'Photos'**
  String get prepCategoryPhotos;

  /// No description provided for @personalizationTitle.
  ///
  /// In en, this message translates to:
  /// **'Personalization'**
  String get personalizationTitle;

  /// No description provided for @personalizationBackgroundScene.
  ///
  /// In en, this message translates to:
  /// **'Background scene'**
  String get personalizationBackgroundScene;

  /// No description provided for @personalizationBackgroundFootnote.
  ///
  /// In en, this message translates to:
  /// **'Full illustrated scenes are coming soon — for now each choice tints the night sky.'**
  String get personalizationBackgroundFootnote;

  /// No description provided for @personalizationColorTheme.
  ///
  /// In en, this message translates to:
  /// **'Countdown color theme'**
  String get personalizationColorTheme;

  /// No description provided for @personalizationDisplayStyle.
  ///
  /// In en, this message translates to:
  /// **'Countdown display style'**
  String get personalizationDisplayStyle;

  /// No description provided for @personalizationSnowDensity.
  ///
  /// In en, this message translates to:
  /// **'Snow density'**
  String get personalizationSnowDensity;

  /// No description provided for @personalizationReduceMotionSection.
  ///
  /// In en, this message translates to:
  /// **'Reduce motion / battery saver'**
  String get personalizationReduceMotionSection;

  /// No description provided for @personalizationPauseAnimation.
  ///
  /// In en, this message translates to:
  /// **'Pause background animation'**
  String get personalizationPauseAnimation;

  /// No description provided for @personalizationPauseAnimationSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Freezes snow and twinkle lights on their first frame'**
  String get personalizationPauseAnimationSubtitle;

  /// No description provided for @sceneSantaReindeer.
  ///
  /// In en, this message translates to:
  /// **'🎅 Santa & Reindeer'**
  String get sceneSantaReindeer;

  /// No description provided for @sceneDecoratedTree.
  ///
  /// In en, this message translates to:
  /// **'🎄 Decorated Tree'**
  String get sceneDecoratedTree;

  /// No description provided for @sceneFireplace.
  ///
  /// In en, this message translates to:
  /// **'🔥 Fireplace'**
  String get sceneFireplace;

  /// No description provided for @sceneSnowman.
  ///
  /// In en, this message translates to:
  /// **'⛄ Snowman'**
  String get sceneSnowman;

  /// No description provided for @sceneSnowyLandscape.
  ///
  /// In en, this message translates to:
  /// **'🏔️ Snowy Landscape'**
  String get sceneSnowyLandscape;

  /// No description provided for @sceneAurora.
  ///
  /// In en, this message translates to:
  /// **'🌌 Aurora'**
  String get sceneAurora;

  /// No description provided for @styleModern.
  ///
  /// In en, this message translates to:
  /// **'Modern'**
  String get styleModern;

  /// No description provided for @styleClassic.
  ///
  /// In en, this message translates to:
  /// **'Classic'**
  String get styleClassic;

  /// No description provided for @styleMinimal.
  ///
  /// In en, this message translates to:
  /// **'Minimal'**
  String get styleMinimal;

  /// No description provided for @styleFestive.
  ///
  /// In en, this message translates to:
  /// **'Festive'**
  String get styleFestive;

  /// No description provided for @densityOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get densityOff;

  /// No description provided for @densityLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get densityLight;

  /// No description provided for @densityMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get densityMedium;

  /// No description provided for @densityHeavy.
  ///
  /// In en, this message translates to:
  /// **'Heavy'**
  String get densityHeavy;

  /// No description provided for @widgetsGalleryTitle.
  ///
  /// In en, this message translates to:
  /// **'Home Screen Widgets'**
  String get widgetsGalleryTitle;

  /// No description provided for @widgetsSectionDesigns.
  ///
  /// In en, this message translates to:
  /// **'Widget designs'**
  String get widgetsSectionDesigns;

  /// No description provided for @widgetsSectionDesignsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Pick a size when you add the widget from your home screen. All sizes stay in sync automatically.'**
  String get widgetsSectionDesignsSubtitle;

  /// No description provided for @widgetsHowToAddTitle.
  ///
  /// In en, this message translates to:
  /// **'How to add it manually'**
  String get widgetsHowToAddTitle;

  /// No description provided for @widgetsStep1Title.
  ///
  /// In en, this message translates to:
  /// **'Long-press your home screen'**
  String get widgetsStep1Title;

  /// No description provided for @widgetsStep1Desc.
  ///
  /// In en, this message translates to:
  /// **'Touch and hold any empty area until the icons start to jiggle or a menu appears.'**
  String get widgetsStep1Desc;

  /// No description provided for @widgetsStep2Title.
  ///
  /// In en, this message translates to:
  /// **'Tap \"Widgets\" (or the + button)'**
  String get widgetsStep2Title;

  /// No description provided for @widgetsStep2Desc.
  ///
  /// In en, this message translates to:
  /// **'Look for Christmas Countdown in the list of available widgets.'**
  String get widgetsStep2Desc;

  /// No description provided for @widgetsStep3Title.
  ///
  /// In en, this message translates to:
  /// **'Choose a size and place it'**
  String get widgetsStep3Title;

  /// No description provided for @widgetsStep3Desc.
  ///
  /// In en, this message translates to:
  /// **'Drag the widget onto your home screen, then tap outside it to finish.'**
  String get widgetsStep3Desc;

  /// No description provided for @widgetsAdLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading your reward ad — try again in a moment.'**
  String get widgetsAdLoading;

  /// No description provided for @widgetsWatchAdButton.
  ///
  /// In en, this message translates to:
  /// **'Watch ad to add widget'**
  String get widgetsWatchAdButton;

  /// No description provided for @widgetsSeeHowButton.
  ///
  /// In en, this message translates to:
  /// **'See how to add it below'**
  String get widgetsSeeHowButton;

  /// No description provided for @widgetNotConfigured.
  ///
  /// In en, this message translates to:
  /// **'Open the app to set up your countdown'**
  String get widgetNotConfigured;

  /// No description provided for @widgetSkinTreeName.
  ///
  /// In en, this message translates to:
  /// **'Christmas Tree'**
  String get widgetSkinTreeName;

  /// No description provided for @widgetSkinWreathName.
  ///
  /// In en, this message translates to:
  /// **'Wreath & Candles'**
  String get widgetSkinWreathName;

  /// No description provided for @widgetSkinSnowmanName.
  ///
  /// In en, this message translates to:
  /// **'Festive Snowman'**
  String get widgetSkinSnowmanName;

  /// No description provided for @widgetSkinSleighName.
  ///
  /// In en, this message translates to:
  /// **'Santa\'s Sleigh'**
  String get widgetSkinSleighName;

  /// No description provided for @widgetSkinGingerbreadName.
  ///
  /// In en, this message translates to:
  /// **'Gingerbread House'**
  String get widgetSkinGingerbreadName;

  /// No description provided for @widgetSkinAuroraName.
  ///
  /// In en, this message translates to:
  /// **'Night Aurora'**
  String get widgetSkinAuroraName;

  /// No description provided for @widgetSkinTreeTagline.
  ///
  /// In en, this message translates to:
  /// **'Light, peace, and home'**
  String get widgetSkinTreeTagline;

  /// No description provided for @widgetSkinWreathTagline.
  ///
  /// In en, this message translates to:
  /// **'Warmth in every corner'**
  String get widgetSkinWreathTagline;

  /// No description provided for @widgetSkinSnowmanTagline.
  ///
  /// In en, this message translates to:
  /// **'Hot cocoa & laughter'**
  String get widgetSkinSnowmanTagline;

  /// No description provided for @widgetSkinSleighTagline.
  ///
  /// In en, this message translates to:
  /// **'The North Pole is getting ready'**
  String get widgetSkinSleighTagline;

  /// No description provided for @widgetSkinGingerbreadTagline.
  ///
  /// In en, this message translates to:
  /// **'Cinnamon, honey, happiness'**
  String get widgetSkinGingerbreadTagline;

  /// No description provided for @widgetSkinAuroraTagline.
  ///
  /// In en, this message translates to:
  /// **'Magic under the stars'**
  String get widgetSkinAuroraTagline;

  /// No description provided for @widgetSizeSmallLabel.
  ///
  /// In en, this message translates to:
  /// **'Small (2x2)'**
  String get widgetSizeSmallLabel;

  /// No description provided for @widgetSizeWideLabel.
  ///
  /// In en, this message translates to:
  /// **'Wide (4x2)'**
  String get widgetSizeWideLabel;

  /// No description provided for @widgetsPreviewDaysToGo.
  ///
  /// In en, this message translates to:
  /// **'days to go'**
  String get widgetsPreviewDaysToGo;

  /// No description provided for @widgetsPreviewDaysHours.
  ///
  /// In en, this message translates to:
  /// **'days, {hours} hrs'**
  String widgetsPreviewDaysHours(int hours);

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @shareLabel.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get shareLabel;

  /// No description provided for @saveLabel.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get saveLabel;

  /// No description provided for @formFieldRequired.
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get formFieldRequired;

  /// No description provided for @comingSoon.
  ///
  /// In en, this message translates to:
  /// **'{title} — coming soon'**
  String comingSoon(String title);

  /// No description provided for @navCountdown.
  ///
  /// In en, this message translates to:
  /// **'Countdown'**
  String get navCountdown;

  /// No description provided for @navAdvent.
  ///
  /// In en, this message translates to:
  /// **'Advent'**
  String get navAdvent;

  /// No description provided for @navMusic.
  ///
  /// In en, this message translates to:
  /// **'Music'**
  String get navMusic;

  /// No description provided for @navWishlist.
  ///
  /// In en, this message translates to:
  /// **'Prep List'**
  String get navWishlist;

  /// No description provided for @onboardingReminderTitle.
  ///
  /// In en, this message translates to:
  /// **'When should we remind you?'**
  String get onboardingReminderTitle;

  /// No description provided for @onboardingReminderSubtitle.
  ///
  /// In en, this message translates to:
  /// **'We\'ll send one gentle nudge a day in December so you never miss opening today\'s advent door.'**
  String get onboardingReminderSubtitle;

  /// No description provided for @onboardingContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get onboardingContinue;

  /// No description provided for @onboardingNotifTitle.
  ///
  /// In en, this message translates to:
  /// **'Stay in the loop'**
  String get onboardingNotifTitle;

  /// No description provided for @onboardingNotifSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Turn on notifications to get that daily advent reminder. You can change this anytime in Settings.'**
  String get onboardingNotifSubtitle;

  /// No description provided for @onboardingAllow.
  ///
  /// In en, this message translates to:
  /// **'Allow notifications'**
  String get onboardingAllow;

  /// No description provided for @onboardingSkip.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get onboardingSkip;

  /// No description provided for @settingsSectionLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsSectionLanguage;

  /// No description provided for @settingsLanguageSystemDefault.
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get settingsLanguageSystemDefault;

  /// No description provided for @settingsSectionNotifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get settingsSectionNotifications;

  /// No description provided for @settingsAdventReminderTitle.
  ///
  /// In en, this message translates to:
  /// **'Advent door reminder'**
  String get settingsAdventReminderTitle;

  /// No description provided for @settingsAdventReminderSubtitle.
  ///
  /// In en, this message translates to:
  /// **'One notification a day during December'**
  String get settingsAdventReminderSubtitle;

  /// No description provided for @settingsReminderTimeLabel.
  ///
  /// In en, this message translates to:
  /// **'Reminder time'**
  String get settingsReminderTimeLabel;

  /// No description provided for @settingsSectionSound.
  ///
  /// In en, this message translates to:
  /// **'Sound'**
  String get settingsSectionSound;

  /// No description provided for @settingsSoundToggleTitle.
  ///
  /// In en, this message translates to:
  /// **'App sounds'**
  String get settingsSoundToggleTitle;

  /// No description provided for @settingsSoundToggleSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Chimes and celebration sounds across the app'**
  String get settingsSoundToggleSubtitle;

  /// No description provided for @settingsSectionAppearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get settingsSectionAppearance;

  /// No description provided for @settingsAppearanceSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Background scene, colors, snow density and more'**
  String get settingsAppearanceSubtitle;

  /// No description provided for @settingsSectionWidgets.
  ///
  /// In en, this message translates to:
  /// **'Home screen widgets'**
  String get settingsSectionWidgets;

  /// No description provided for @settingsWidgetsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Browse and add the countdown widget to your home screen'**
  String get settingsWidgetsSubtitle;

  /// No description provided for @settingsSectionAbout.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get settingsSectionAbout;

  /// No description provided for @settingsVersionLabel.
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get settingsVersionLabel;

  /// No description provided for @settingsRateApp.
  ///
  /// In en, this message translates to:
  /// **'Rate this app'**
  String get settingsRateApp;

  /// No description provided for @countdownShareText.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, one{{days} day} other{{days} days}} until {label}! 🎄 #ChristmasCountdown'**
  String countdownShareText(int days, String label);

  /// No description provided for @shareDownloadCta.
  ///
  /// In en, this message translates to:
  /// **'Try it yourself: {url}'**
  String shareDownloadCta(String url);

  /// No description provided for @settingsShareApp.
  ///
  /// In en, this message translates to:
  /// **'Share this app'**
  String get settingsShareApp;

  /// No description provided for @settingsShareAppMessage.
  ///
  /// In en, this message translates to:
  /// **'Counting down to Christmas {year} with this app 🎄 https://play.google.com/store/apps/details?id={packageName}'**
  String settingsShareAppMessage(int year, String packageName);

  /// No description provided for @settingsPrivacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get settingsPrivacyPolicy;

  /// No description provided for @settingsTermsOfService.
  ///
  /// In en, this message translates to:
  /// **'Terms of service'**
  String get settingsTermsOfService;

  /// No description provided for @settingsContactSupport.
  ///
  /// In en, this message translates to:
  /// **'Contact support'**
  String get settingsContactSupport;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'de',
    'en',
    'es',
    'fr',
    'it',
    'pt',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'it':
      return AppLocalizationsIt();
    case 'pt':
      return AppLocalizationsPt();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
