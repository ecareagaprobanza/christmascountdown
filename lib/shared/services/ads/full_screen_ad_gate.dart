/// Shared cooldown so App Open, Interstitial, and Rewarded ads — three
/// independent managers — never show back-to-back. Each manager calls
/// [markShown] right before presenting, and checks [canShow] first.
abstract final class FullScreenAdGate {
  static DateTime? _lastShownAt;
  static const Duration _cooldown = Duration(seconds: 30);

  static void markShown() => _lastShownAt = DateTime.now();

  static bool get canShow {
    final last = _lastShownAt;
    if (last == null) return true;
    return DateTime.now().difference(last) > _cooldown;
  }
}
