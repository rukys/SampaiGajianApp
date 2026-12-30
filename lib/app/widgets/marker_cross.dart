import 'package:material_ui/material_ui.dart';

import '../theme/game_theme_context.dart';

class MarkerCross extends StatelessWidget {
  const MarkerCross({super.key, required this.drawnShare, this.child});

  static const _inkOpacity = 0.55;

  final double drawnShare;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _CrossPainter(
        drawnShare: drawnShare,
        color: context.gameColors.danger.withValues(alpha: _inkOpacity),
        strokeWidth: context.gameShapes.outlineThick,
      ),
      child: SizedBox.expand(
        child: Center(
          child: FittedBox(fit: BoxFit.scaleDown, child: child),
        ),
      ),
    );
  }
}

class _CrossPainter extends CustomPainter {
  const _CrossPainter({required this.drawnShare, required this.color, required this.strokeWidth});

  static const _insetShare = 0.12;
  static const _bendShare = 0.06;

  final double drawnShare;
  final Color color;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;
    final side = size.shortestSide * (1 - 2 * _insetShare);
    final square = Rect.fromCenter(center: size.center(Offset.zero), width: side, height: side);
    final bend = Offset(0, size.shortestSide * _bendShare);
    _paintStroke(canvas, paint, square.topLeft, square.bottomRight, bend, drawnShare * 2);
    _paintStroke(canvas, paint, square.topRight, square.bottomLeft, -bend, drawnShare * 2 - 1);
  }

  void _paintStroke(
    Canvas canvas,
    Paint paint,
    Offset start,
    Offset end,
    Offset bend,
    double strokeShare,
  ) {
    if (strokeShare <= 0) {
      return;
    }
    final middle = Offset.lerp(start, end, 0.5) ?? start;
    final control = middle + bend;
    final stroke = Path()
      ..moveTo(start.dx, start.dy)
      ..quadraticBezierTo(control.dx, control.dy, end.dx, end.dy);
    for (final metric in stroke.computeMetrics()) {
      canvas.drawPath(metric.extractPath(0, metric.length * strokeShare.clamp(0, 1)), paint);
    }
  }

  @override
  bool shouldRepaint(_CrossPainter oldDelegate) {
    return oldDelegate.drawnShare != drawnShare ||
        oldDelegate.color != color ||
        oldDelegate.strokeWidth != strokeWidth;
  }
}
