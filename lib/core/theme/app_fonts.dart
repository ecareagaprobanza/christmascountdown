/// Font family names for the fonts bundled under assets/fonts and declared
/// in pubspec.yaml. We intentionally do NOT use the `google_fonts` package's
/// runtime-fetch API here — the megaprompt spec requires fonts to work
/// offline from first launch, so the actual .ttf files are bundled as
/// assets and referenced by family name directly. This avoids any network
/// dependency (and the google_fonts runtime cache) entirely.
abstract final class AppFonts {
  /// Display font for headlines, the countdown numbers, and section titles.
  /// Variable font (weight axis available from 300-700).
  static const String display = 'Fredoka';

  /// Accent/logo font for festive flourishes (app name lockup, the
  /// "Merry Christmas!" celebration screen, Advent day headers).
  static const String accent = 'MountainsOfChristmas';

  /// Body copy font for legibility. Variable font.
  static const String body = 'Inter';
}
