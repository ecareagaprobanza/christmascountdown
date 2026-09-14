import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_theme.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../../../shared/widgets/glass/glass_panel.dart';
import '../../domain/countdown_status.dart';

/// The big countdown readout: "days remaining" is the headline stat in its
/// own glowing hero card (what a user actually cares about at a glance),
/// with hours/minutes/seconds ticking underneath as a smaller supporting
/// row — rather than four equally-weighted boxes competing for attention.
class CountdownDisplay extends StatelessWidget {
  const CountdownDisplay({super.key, required this.status, this.accentColor = AppColors.warmGold});

  final CountdownStatus status;
  final Color accentColor;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      children: [
        _HeroDaysCard(value: status.days, label: l10n.daysLabel, accentColor: accentColor),
        const SizedBox(height: 24),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _Unit(value: status.hours, label: l10n.hoursLabel, accentColor: accentColor),
            const SizedBox(width: 8),
            _Colon(color: accentColor),
            const SizedBox(width: 8),
            _Unit(value: status.minutes, label: l10n.minutesLabel, accentColor: accentColor),
            const SizedBox(width: 8),
            _Colon(color: accentColor),
            const SizedBox(width: 8),
            _Unit(value: status.seconds, label: l10n.secondsLabel, accentColor: accentColor),
          ],
        ),
      ],
    );
  }
}

/// Pulses an extra glow behind [child] off the same [animation] driving an
/// `AnimatedSwitcher` transition (rise then fall, peaking mid-transition) —
/// a cheap "flash" tied to every digit change with no extra
/// [AnimationController] of its own.
class _DigitGlow extends AnimatedWidget {
  const _DigitGlow({required Animation<double> animation, required this.glowColor, required this.child})
      : super(listenable: animation);

  final Color glowColor;
  final Widget child;

  Animation<double> get _t => listenable as Animation<double>;

  @override
  Widget build(BuildContext context) {
    final t = _t.value.clamp(0.0, 1.0);
    final glow = t < 0.6 ? t / 0.6 : (1 - t) / 0.4;
    return DecoratedBox(
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(color: glowColor.withValues(alpha: 0.5 * glow), blurRadius: 30 * glow, spreadRadius: 2 * glow),
        ],
      ),
      child: child,
    );
  }
}

/// A bouncy "pop" transition for digit changes: fade drives opacity (stays
/// within Flutter's required 0..1 range) while a separate overshoot curve
/// drives scale, so the number springs in past full size before settling.
Widget _popTransition({
  required Widget child,
  required Animation<double> animation,
  required Color glowColor,
  required double scaleBegin,
}) {
  final scaleCurve = CurvedAnimation(parent: animation, curve: Curves.easeOutBack);
  return FadeTransition(
    opacity: animation,
    child: ScaleTransition(
      scale: Tween<double>(begin: scaleBegin, end: 1.0).animate(scaleCurve),
      child: _DigitGlow(animation: animation, glowColor: glowColor, child: child),
    ),
  );
}

class _HeroDaysCard extends StatelessWidget {
  const _HeroDaysCard({required this.value, required this.label, required this.accentColor});

  final int value;
  final String label;
  final Color accentColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(36),
        boxShadow: [
          BoxShadow(color: accentColor.withValues(alpha: 0.35), blurRadius: 64, spreadRadius: -4),
        ],
      ),
      child: GlassPanel(
        borderRadius: 36,
        padding: const EdgeInsets.symmetric(vertical: 34),
        tint: accentColor,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 550),
              transitionBuilder: (child, animation) =>
                  _popTransition(child: child, animation: animation, glowColor: accentColor, scaleBegin: 0.55),
              // FittedBox + scaleDown, not a bare Text: at large accessibility
              // text-scale factors (or a 3-digit day count at the largest
              // scales), the unclamped 116pt style can outgrow the card's
              // width and wrap mid-number. This shrinks the whole digit
              // instead of letting it wrap or overflow.
              child: FittedBox(
                key: ValueKey(value),
                fit: BoxFit.scaleDown,
                child: Text(
                  '$value',
                  style: AppTextTheme.countdownDigits(accentColor, size: 116).copyWith(
                    shadows: [Shadow(color: accentColor.withValues(alpha: 0.6), blurRadius: 24)],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    letterSpacing: 4,
                    fontSize: 13,
                    color: AppColors.snowWhite.withValues(alpha: 0.85),
                  ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Colon extends StatelessWidget {
  const _Colon({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 14),
      child: Text(':', style: AppTextTheme.countdownDigits(color.withValues(alpha: 0.5), size: 26)),
    );
  }
}

class _Unit extends StatelessWidget {
  const _Unit({required this.value, required this.label, required this.accentColor});

  final int value;
  final String label;
  final Color accentColor;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GlassPanel(
        borderRadius: 20,
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 350),
              transitionBuilder: (child, animation) =>
                  _popTransition(child: child, animation: animation, glowColor: accentColor, scaleBegin: 0.7),
              child: Text(
                value.toString().padLeft(2, '0'),
                key: ValueKey(value),
                style: AppTextTheme.countdownDigits(AppColors.snowWhite, size: 30),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: Theme.of(context)
                  .textTheme
                  .labelSmall
                  ?.copyWith(letterSpacing: 1.2, color: accentColor.withValues(alpha: 0.9)),
            ),
          ],
        ),
      ),
    );
  }
}
