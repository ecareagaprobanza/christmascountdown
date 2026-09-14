/// Static content for one Advent Calendar door: a fun fact / short history
/// note about a Christmas tradition, plus a photo to reveal (and offer as
/// a wallpaper). `imageAsset` is a placeholder path under
/// `assets/advent/` — the user needs to supply the actual festive photos
/// (see project README / build notes); until then the UI falls back to a
/// generated gradient tile so the screen still looks finished.
class AdventDayContent {
  const AdventDayContent({
    required this.day,
    required this.title,
    required this.fact,
    this.imageAsset,
    this.hasMiniGame = false,
  });

  final int day;
  final String title;
  final String fact;
  final String? imageAsset;
  final bool hasMiniGame;
}
