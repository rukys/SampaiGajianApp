import 'package:material_ui/material_ui.dart';

import '../theme/game_theme_context.dart';

class BuntingFlags extends StatelessWidget {
  const BuntingFlags({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.gameColors;
    return ExcludeSemantics(
      child: SizedBox(
        height: context.gameSizes.buntingHeight,
        child: CustomPaint(
          size: Size.infinite,
          painter: _BuntingPainter(
            flagColors: [colors.primary, colors.accent, colors.good, colors.card],
            inkColor: colors.ink,
            outlineWidth: context.gameShapes.outlineThin,
          ),
        ),
      ),
    );
  }
}

class _BuntingPainter extends CustomPainter {
  const _BuntingPainter({
    required this.flagColors,
    required this.inkColor,
    required this.outlineWidth,
  });

  static const _flagSpacing = 44.0;
  static const _flagWidthShare = 0.7;
  static const _ropeSagShare = 0.3;

  final List<Color> flagColors;
  final Color inkColor;
  final double outlineWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final outline = Paint()
      ..color = inkColor
      ..style = PaintingStyle.stroke
      ..strokeJoin = StrokeJoin.round
      ..strokeWidth = outlineWidth;
    final sag = size.height * _ropeSagShare;
    double ropeHeightAt(double x) {
      final share = x / size.width;
      return sag * 4 * share * (1 - share);
    }

    final flagCount = (size.width / _flagSpacing).floor();
    if (flagCount == 0) {
      return;
    }
    final spacing = size.width / flagCount;
    final halfWidth = spacing * _flagWidthShare / 2;
    final flagHeight = size.height - sag - outlineWidth;
    for (var index = 0; index < flagCount; index++) {
      final centerX = spacing * (index + 0.5);
      final flag = Path()
        ..moveTo(centerX - halfWidth, ropeHeightAt(centerX - halfWidth))
        ..lineTo(centerX + halfWidth, ropeHeightAt(centerX + halfWidth))
        ..lineTo(centerX, ropeHeightAt(centerX) + flagHeight)
        ..close();
      canvas
        ..drawPath(flag, Paint()..color = flagColors[index % flagColors.length])
        ..drawPath(flag, outline);
    }
    final rope = Path()
      ..moveTo(0, 0)
      ..quadraticBezierTo(size.width / 2, sag * 2, size.width, 0);
    canvas.drawPath(rope, outline);
  }

  @override
  bool shouldRepaint(_BuntingPainter oldDelegate) {
    return oldDelegate.flagColors != flagColors ||
        oldDelegate.inkColor != inkColor ||
        oldDelegate.outlineWidth != outlineWidth;
  }
}
