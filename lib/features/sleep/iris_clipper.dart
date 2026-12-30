import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

class IrisClipper extends CustomClipper<Path> {
  const IrisClipper({required this.center, required this.closingShare, required this.openingShare});

  final Offset? center;
  final double closingShare;
  final double openingShare;

  @override
  Path getClip(Size size) {
    final screen = Offset.zero & size;
    final origin = center ?? screen.center;
    final coverRadius = [
      screen.topLeft,
      screen.topRight,
      screen.bottomLeft,
      screen.bottomRight,
    ].map((corner) => (corner - origin).distance).reduce(math.max);
    if (closingShare < 1) {
      return Path()..addOval(Rect.fromCircle(center: origin, radius: coverRadius * closingShare));
    }
    return Path()
      ..fillType = PathFillType.evenOdd
      ..addRect(screen)
      ..addOval(Rect.fromCircle(center: origin, radius: coverRadius * openingShare));
  }

  @override
  bool shouldReclip(IrisClipper oldClipper) {
    return oldClipper.center != center ||
        oldClipper.closingShare != closingShare ||
        oldClipper.openingShare != openingShare;
  }
}
