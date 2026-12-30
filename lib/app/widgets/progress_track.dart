import 'package:material_ui/material_ui.dart';

import '../theme/game_motion.dart';
import '../theme/game_theme_context.dart';

class ProgressTrack extends StatelessWidget {
  const ProgressTrack({super.key, required this.fraction, required this.fillColor});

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
            painter: _TrackPainter(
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

class _TrackPainter extends CustomPainter {
  const _TrackPainter({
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
  bool shouldRepaint(_TrackPainter oldDelegate) {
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
