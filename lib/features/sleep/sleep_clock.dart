import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../app/theme/game_theme_context.dart';

class SleepClock extends StatelessWidget {
  const SleepClock({super.key, required this.nightShare});

  static const _bedtimeMinutes = 22 * Duration.minutesPerHour;
  static const _sleepMinutes = 8 * Duration.minutesPerHour;

  final double nightShare;

  @override
  Widget build(BuildContext context) {
    final colors = context.gameColors;
    final shapes = context.gameShapes;
    return CustomPaint(
      size: Size.square(context.gameSizes.sleepClock),
      painter: _ClockPainter(
        clockMinutes: _bedtimeMinutes + _sleepMinutes * nightShare,
        faceColor: colors.card,
        inkColor: colors.ink,
        hourHandColor: colors.accent,
        rimWidth: shapes.outlineThick,
        handWidth: shapes.outlineThick,
      ),
    );
  }
}

class _ClockPainter extends CustomPainter {
  const _ClockPainter({
    required this.clockMinutes,
    required this.faceColor,
    required this.inkColor,
    required this.hourHandColor,
    required this.rimWidth,
    required this.handWidth,
  });

  static const _hoursOnFace = 12;
  static const _tickStart = 0.78;
  static const _tickEnd = 0.88;
  static const _hourHandLength = 0.45;
  static const _minuteHandLength = 0.68;

  final double clockMinutes;
  final Color faceColor;
  final Color inkColor;
  final Color hourHandColor;
  final double rimWidth;
  final double handWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = size.shortestSide / 2 - rimWidth;
    final line = Paint()
      ..color = inkColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = rimWidth
      ..strokeCap = StrokeCap.round;
    canvas
      ..drawCircle(center, radius, Paint()..color = faceColor)
      ..drawCircle(center, radius, line);
    for (var hour = 0; hour < _hoursOnFace; hour++) {
      final direction = _directionFor(hour / _hoursOnFace);
      canvas.drawLine(
        center + direction * (radius * _tickStart),
        center + direction * (radius * _tickEnd),
        line,
      );
    }
    final hours = clockMinutes / Duration.minutesPerHour;
    final hourTip = center + _directionFor(hours / _hoursOnFace) * (radius * _hourHandLength);
    final minuteTip = center + _directionFor(hours) * (radius * _minuteHandLength);
    canvas
      ..drawLine(center, minuteTip, line..strokeWidth = handWidth)
      ..drawLine(center, hourTip, line..strokeWidth = handWidth * 3)
      ..drawLine(
        center,
        hourTip,
        line
          ..color = hourHandColor
          ..strokeWidth = handWidth,
      )
      ..drawCircle(center, handWidth * 2, Paint()..color = inkColor);
  }

  Offset _directionFor(double turns) {
    return Offset.fromDirection(turns * 2 * math.pi - math.pi / 2);
  }

  @override
  bool shouldRepaint(_ClockPainter oldDelegate) {
    return oldDelegate.clockMinutes != clockMinutes ||
        oldDelegate.faceColor != faceColor ||
        oldDelegate.inkColor != inkColor ||
        oldDelegate.hourHandColor != hourHandColor ||
        oldDelegate.rimWidth != rimWidth ||
        oldDelegate.handWidth != handWidth;
  }
}
