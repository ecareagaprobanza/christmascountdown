import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_theme.dart';
import '../../../../data/models/advent/advent_progress.dart';

enum AdventDoorState { locked, today, opened }

/// Renders the 25-door Advent Calendar as a decorated Christmas tree instead
/// of a flat grid: a star topper (day 25), five canopy rows of round
/// ornaments (days 1-20, narrowest at the top), and a row of gift boxes at
/// the foot of the trunk (days 21-24).
class AdventTree extends StatelessWidget {
  const AdventTree({
    super.key,
    required this.progress,
    required this.todayDoorNumber,
    required this.onTapDoor,
    this.reduceMotion = false,
  });

  final AdventProgress progress;
  final int? todayDoorNumber;
  final bool reduceMotion;
  final void Function(int day) onTapDoor;

  // Canopy rows, top to bottom — widths are fractions of the tree's total
  // width, used both by the painter (silhouette) and to place ornaments.
  static const List<int> _canopyRowCounts = [2, 3, 4, 5, 6];
  static const List<double> _canopyRowY = [0.16, 0.305, 0.45, 0.595, 0.74];
  static const List<double> _canopyRowHalfWidth = [0.11, 0.17, 0.235, 0.30, 0.365];
  static const int _baseGiftCount = 4;

  AdventDoorState _stateFor(int day) {
    if (progress.isOpened(day)) return AdventDoorState.opened;
    if (todayDoorNumber == day) return AdventDoorState.today;
    return AdventDoorState.locked;
  }

  bool _isUnlockable(int day) => progress.isOpened(day) || (todayDoorNumber != null && day <= todayDoorNumber!);

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final height = width / 0.68;
        final ornamentSize = width * 0.115;
        final giftSize = width * 0.135;
        final starSize = width * 0.16;

        final children = <Widget>[
          Positioned.fill(child: CustomPaint(painter: _TreePainter())),
          _positioned(width, height, 0.5, 0.03, starSize, _Star(day: 25, state: _stateFor(25), onTap: _isUnlockable(25) ? () => onTapDoor(25) : null)),
        ];

        var day = 1;
        for (var row = 0; row < _canopyRowCounts.length; row++) {
          final count = _canopyRowCounts[row];
          final y = _canopyRowY[row];
          final halfWidth = _canopyRowHalfWidth[row];
          for (var i = 0; i < count; i++) {
            final x = count == 1 ? 0.5 : 0.5 - halfWidth + (2 * halfWidth) * (i / (count - 1));
            final thisDay = day;
            children.add(_positioned(
              width,
              height,
              x,
              y,
              ornamentSize,
              _Ornament(
                day: thisDay,
                state: _stateFor(thisDay),
                reduceMotion: reduceMotion,
                onTap: _isUnlockable(thisDay) ? () => onTapDoor(thisDay) : null,
              ),
            ));
            day++;
          }
        }

        for (var i = 0; i < _baseGiftCount; i++) {
          final x = 0.5 - 0.34 + (0.68) * (i / (_baseGiftCount - 1));
          final thisDay = day;
          children.add(_positioned(
            width,
            height,
            x,
            0.935,
            giftSize,
            _GiftBox(
              day: thisDay,
              state: _stateFor(thisDay),
              onTap: _isUnlockable(thisDay) ? () => onTapDoor(thisDay) : null,
            ),
          ));
          day++;
        }

        return SizedBox(width: width, height: height, child: Stack(clipBehavior: Clip.none, children: children));
      },
    );
  }

  Widget _positioned(double width, double height, double xFraction, double yFraction, double size, Widget child) {
    return Positioned(
      left: width * xFraction - size / 2,
      top: height * yFraction - size / 2,
      width: size,
      height: size,
      child: child,
    );
  }
}

class _TreePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Trunk.
    final trunkRect = RRect.fromRectAndRadius(
      Rect.fromCenter(center: Offset(w * 0.5, h * 0.895), width: w * 0.09, height: h * 0.13),
      const Radius.circular(4),
    );
    canvas.drawRRect(trunkRect, Paint()..color = const Color(0xFF5A3A22));

    // Ground shadow.
    canvas.drawOval(
      Rect.fromCenter(center: Offset(w * 0.5, h * 0.975), width: w * 0.62, height: h * 0.03),
      Paint()..color = Colors.black.withValues(alpha: 0.25),
    );

    final foliagePaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [AppColors.hollyGreen, AppColors.pineGreen],
      ).createShader(Rect.fromLTWH(0, 0, w, h));
    final outlinePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4
      ..color = AppColors.warmGold.withValues(alpha: 0.35);

    // Three overlapping scalloped tiers, widest at the bottom.
    _drawTier(canvas, w, apexY: h * 0.02, baseY: h * 0.42, halfWidth: w * 0.20, bumps: 5, paint: foliagePaint, outline: outlinePaint);
    _drawTier(canvas, w, apexY: h * 0.28, baseY: h * 0.66, halfWidth: w * 0.30, bumps: 6, paint: foliagePaint, outline: outlinePaint);
    _drawTier(canvas, w, apexY: h * 0.52, baseY: h * 0.90, halfWidth: w * 0.40, bumps: 7, paint: foliagePaint, outline: outlinePaint);
  }

  void _drawTier(
    Canvas canvas,
    double w, {
    required double apexY,
    required double baseY,
    required double halfWidth,
    required int bumps,
    required Paint paint,
    required Paint outline,
  }) {
    final apex = Offset(w * 0.5, apexY);
    final left = Offset(w * 0.5 - halfWidth, baseY);
    final right = Offset(w * 0.5 + halfWidth, baseY);

    final path = Path()..moveTo(apex.dx, apex.dy);
    path.lineTo(right.dx, right.dy);

    // Scalloped bottom edge: a run of small semicircle "bumps" from right to
    // left, giving the silhouette a fluffy pine-branch feel instead of a
    // flat triangle edge.
    final bumpWidth = (right.dx - left.dx) / bumps;
    for (var i = 0; i < bumps; i++) {
      final x0 = right.dx - bumpWidth * i;
      final x1 = right.dx - bumpWidth * (i + 1);
      final midX = (x0 + x1) / 2;
      path.quadraticBezierTo(midX, baseY + bumpWidth * 0.42, x1, baseY);
    }
    path.close();

    canvas.drawPath(path, paint);
    canvas.drawPath(path, outline);
  }

  @override
  bool shouldRepaint(covariant _TreePainter oldDelegate) => false;
}

class _Star extends StatelessWidget {
  const _Star({required this.day, required this.state, required this.onTap});

  final int day;
  final AdventDoorState state;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final locked = state == AdventDoorState.locked;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: const LinearGradient(colors: [AppColors.warmGold, AppColors.emberOrange]),
          boxShadow: [BoxShadow(color: AppColors.warmGold.withValues(alpha: locked ? 0.15 : 0.6), blurRadius: 16, spreadRadius: 2)],
        ),
        child: Center(
          child: locked
              ? const Icon(Icons.lock_outline, color: Colors.white70, size: 18)
              : Icon(Icons.star_rounded, color: AppColors.nightBlue, size: 22),
        ),
      ),
    );
  }
}

class _Ornament extends StatefulWidget {
  const _Ornament({required this.day, required this.state, required this.onTap, required this.reduceMotion});

  final int day;
  final AdventDoorState state;
  final bool reduceMotion;
  final VoidCallback? onTap;

  @override
  State<_Ornament> createState() => _OrnamentState();
}

class _OrnamentState extends State<_Ornament> with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 1400));

  @override
  void initState() {
    super.initState();
    if (widget.state == AdventDoorState.today && !widget.reduceMotion) _controller.repeat(reverse: true);
  }

  @override
  void didUpdateWidget(covariant _Ornament oldWidget) {
    super.didUpdateWidget(oldWidget);
    final shouldPulse = widget.state == AdventDoorState.today && !widget.reduceMotion;
    if (shouldPulse && !_controller.isAnimating) {
      _controller.repeat(reverse: true);
    } else if (!shouldPulse && _controller.isAnimating) {
      _controller.stop();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final (gradient, glow) = switch (widget.state) {
      AdventDoorState.today => (const LinearGradient(colors: [AppColors.warmGold, AppColors.emberOrange]), AppColors.warmGold),
      AdventDoorState.opened => (
          LinearGradient(colors: [AppColors.hollyGreen.withValues(alpha: 0.85), AppColors.pineGreen.withValues(alpha: 0.85)]),
          AppColors.hollyGreen
        ),
      AdventDoorState.locked => (null, null),
    };

    Widget ball = Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: gradient,
        color: gradient == null ? AppColors.glassTintDark : null,
        border: Border.all(color: widget.state == AdventDoorState.locked ? AppColors.glassBorder : Colors.white.withValues(alpha: 0.5)),
      ),
      child: Center(
        child: widget.state == AdventDoorState.locked
            ? const Icon(Icons.lock_outline, color: Colors.white54, size: 16)
            : Text('${widget.day}', style: AppTextTheme.countdownDigits(AppColors.nightBlue, size: 15)),
      ),
    );

    if (widget.state == AdventDoorState.locked) {
      final shape = const CircleBorder();
      ball = ClipPath(
        clipper: ShapeBorderClipper(shape: shape),
        child: BackdropFilter(filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2), child: ball),
      );
    }

    return GestureDetector(
      onTap: widget.onTap,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          final t = _controller.value;
          return Container(
            decoration: glow == null
                ? null
                : BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [BoxShadow(color: glow.withValues(alpha: 0.35 + t * 0.35), blurRadius: 8 + t * 8, spreadRadius: 1 + t * 2)],
                  ),
            child: child,
          );
        },
        child: ball,
      ),
    );
  }
}

class _GiftBox extends StatelessWidget {
  const _GiftBox({required this.day, required this.state, required this.onTap});

  final int day;
  final AdventDoorState state;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final locked = state == AdventDoorState.locked;
    final today = state == AdventDoorState.today;
    final boxColor = switch (state) {
      AdventDoorState.today => AppColors.emberOrange,
      AdventDoorState.opened => AppColors.hollyGreen.withValues(alpha: 0.85),
      AdventDoorState.locked => AppColors.glassTintDark,
    };

    return GestureDetector(
      onTap: onTap,
      child: Transform.rotate(
        angle: (day.isEven ? -1 : 1) * 4 * math.pi / 180,
        child: Container(
          decoration: BoxDecoration(
            color: boxColor,
            borderRadius: BorderRadius.circular(6),
            border: Border.all(color: locked ? AppColors.glassBorder : Colors.white.withValues(alpha: 0.6)),
            boxShadow: today ? [BoxShadow(color: AppColors.emberOrange.withValues(alpha: 0.5), blurRadius: 10, spreadRadius: 1)] : null,
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              if (!locked) Container(width: 4, color: AppColors.warmGold.withValues(alpha: 0.9)),
              if (!locked) Container(height: 4, color: AppColors.warmGold.withValues(alpha: 0.9)),
              Center(
                child: locked
                    ? const Icon(Icons.lock_outline, color: Colors.white54, size: 14)
                    : Text('$day', style: AppTextTheme.countdownDigits(AppColors.snowWhite, size: 13)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
