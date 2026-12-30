import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../l10n/generated/app_localizations.dart';
import '../theme/game_motion.dart';
import '../theme/game_theme_context.dart';
import 'triggered_motion.dart';

class StatBar extends StatelessWidget {
  const StatBar({
    super.key,
    required this.label,
    required this.value,
    required this.maxValue,
    required this.fillColor,
    this.icon,
  });

  final String label;
  final int value;
  final int maxValue;
  final Color fillColor;
  final Widget? icon;

  @override
  Widget build(BuildContext context) {
    final spacing = context.gameSpacing;
    final typography = context.gameTypography;
    final fraction = maxValue <= 0 ? 0.0 : (value / maxValue).clamp(0.0, 1.0);
    return Semantics(
      container: true,
      label: AppLocalizations.of(context).statOutOf(label, value, maxValue),
      excludeSemantics: true,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: spacing.extraSmall),
        child: Row(
          children: [
            if (icon case final icon?) ...[
              _PulsingIcon(value: value, icon: icon),
              SizedBox(width: spacing.small),
            ],
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Expanded(child: Text(label, style: typography.labelMedium)),
                      Text('$value', style: typography.labelMedium),
                    ],
                  ),
                  SizedBox(height: spacing.extraSmall),
                  _AnimatedBar(fraction: fraction, fillColor: fillColor),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PulsingIcon extends StatelessWidget {
  const _PulsingIcon({required this.value, required this.icon});

  static const _growth = 0.35;

  final int value;
  final Widget icon;

  @override
  Widget build(BuildContext context) {
    return TriggeredMotion(
      trigger: value,
      duration: GameMotion.statIconPulse,
      builder: (context, share, child) =>
          Transform.scale(scale: 1 + _growth * math.sin(share * math.pi), child: child),
      child: icon,
    );
  }
}

class _AnimatedBar extends StatelessWidget {
  const _AnimatedBar({required this.fraction, required this.fillColor});

  final double fraction;
  final Color fillColor;

  @override
  Widget build(BuildContext context) {
    final colors = context.gameColors;
    final shapes = context.gameShapes;
    return TweenAnimationBuilder<double>(
      tween: Tween(end: fraction),
      duration: context.motionDuration(GameMotion.statBarChange),
      curve: GameMotion.statBarCurve,
      builder: (context, animatedFraction, child) => TweenAnimationBuilder<double>(
        tween: Tween(end: fraction),
        duration: context.motionDuration(GameMotion.statTrailChange),
        curve: GameMotion.statTrailCurve,
        builder: (context, trailFraction, child) => SizedBox(
          height: context.gameSizes.statBarHeight,
          child: CustomPaint(
            painter: _BarPainter(
              fraction: animatedFraction,
              trailFraction: trailFraction,
              fillColor: fillColor,
              trailColor: colors.primary,
              trackColor: colors.sheet,
              inkColor: colors.ink,
              outlineWidth: shapes.outlineThin,
              endLineWidth: shapes.barEndLine,
              radius: shapes.radiusSmall,
            ),
          ),
        ),
      ),
    );
  }
}

class _BarPainter extends CustomPainter {
  const _BarPainter({
    required this.fraction,
    required this.trailFraction,
    required this.fillColor,
    required this.trailColor,
    required this.trackColor,
    required this.inkColor,
    required this.outlineWidth,
    required this.endLineWidth,
    required this.radius,
  });

  final double fraction;
  final double trailFraction;
  final Color fillColor;
  final Color trailColor;
  final Color trackColor;
  final Color inkColor;
  final double outlineWidth;
  final double endLineWidth;
  final double radius;

  @override
  void paint(Canvas canvas, Size size) {
    final track = RRect.fromRectAndRadius(Offset.zero & size, Radius.circular(radius));
    final fillWidth = size.width * fraction;
    canvas
      ..save()
      ..clipRRect(track)
      ..drawRect(Offset.zero & size, Paint()..color = trackColor)
      ..drawRect(
        Rect.fromLTWH(0, 0, size.width * trailFraction, size.height),
        Paint()..color = trailColor,
      )
      ..drawRect(Rect.fromLTWH(0, 0, fillWidth, size.height), Paint()..color = fillColor);
    if (fillWidth > 0 && fillWidth < size.width) {
      final endLine = Paint()
        ..color = inkColor
        ..strokeWidth = endLineWidth;
      canvas.drawLine(Offset(fillWidth, 0), Offset(fillWidth, size.height), endLine);
    }
    canvas.restore();
    final outline = Paint()
      ..color = inkColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = outlineWidth;
    canvas.drawRRect(track, outline);
  }

  @override
  bool shouldRepaint(_BarPainter oldDelegate) {
    return oldDelegate.fraction != fraction ||
        oldDelegate.trailFraction != trailFraction ||
        oldDelegate.fillColor != fillColor ||
        oldDelegate.trailColor != trailColor ||
        oldDelegate.trackColor != trackColor ||
        oldDelegate.inkColor != inkColor ||
        oldDelegate.outlineWidth != outlineWidth ||
        oldDelegate.endLineWidth != endLineWidth ||
        oldDelegate.radius != radius;
  }
}
