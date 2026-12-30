import 'dart:math' as math;
import 'dart:ui';

import 'package:material_ui/material_ui.dart';

class PuffPainter extends CustomPainter {
  const PuffPainter({
    required this.origin,
    required this.rise,
    required this.color,
    required this.shares,
    super.repaint,
  });

  static const _smallestRadiusShare = 0.1;
  static const _largestRadiusShare = 0.28;
  static const _swayShare = 0.16;
  static const _fadeInUntil = 0.2;

  final Offset origin;
  final double rise;
  final Color color;
  final List<double> Function() shares;

  @override
  void paint(Canvas canvas, Size size) {
    for (final share in shares()) {
      if (share <= 0 || share >= 1) {
        continue;
      }
      final opacity = math.min(share / _fadeInUntil, 1 - share).clamp(0.0, 1.0);
      final sway = math.sin(share * 2 * math.pi) * _swayShare * rise;
      final radiusShare =
          lerpDouble(_smallestRadiusShare, _largestRadiusShare, share) ?? _largestRadiusShare;
      canvas.drawCircle(
        origin + Offset(sway, -rise * share),
        rise * radiusShare,
        Paint()..color = color.withValues(alpha: opacity),
      );
    }
  }

  @override
  bool shouldRepaint(PuffPainter oldDelegate) => true;

  @override
  bool hitTest(Offset position) => false;
}
