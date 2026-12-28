import 'package:material_ui/material_ui.dart';

import '../../app/theme/game_theme_context.dart';
import '../../app/widgets/dashed_path.dart';

class CityMapPath extends StatelessWidget {
  const CityMapPath({super.key, required this.isLeftToRight});

  final bool isLeftToRight;

  @override
  Widget build(BuildContext context) {
    final shapes = context.gameShapes;
    return ExcludeSemantics(
      child: SizedBox(
        height: context.gameSizes.levelNode,
        child: CustomPaint(
          size: Size.infinite,
          painter: _RoadPainter(
            color: context.gameColors.ink,
            thickness: shapes.outlineThick,
            dashLength: shapes.dashLength,
            gapLength: shapes.dashGap,
            isLeftToRight: isLeftToRight,
          ),
        ),
      ),
    );
  }
}

class _RoadPainter extends CustomPainter {
  const _RoadPainter({
    required this.color,
    required this.thickness,
    required this.dashLength,
    required this.gapLength,
    required this.isLeftToRight,
  });

  static const _sideInset = 0.25;

  final Color color;
  final double thickness;
  final double dashLength;
  final double gapLength;
  final bool isLeftToRight;

  @override
  void paint(Canvas canvas, Size size) {
    final leftX = size.width * _sideInset;
    final rightX = size.width * (1 - _sideInset);
    final startX = isLeftToRight ? leftX : rightX;
    final endX = isLeftToRight ? rightX : leftX;
    final road = Path()
      ..moveTo(startX, 0)
      ..cubicTo(startX, size.height / 2, endX, size.height / 2, endX, size.height);
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = thickness
      ..strokeCap = StrokeCap.round;
    canvas.drawPath(dashedPath(road, dashLength: dashLength, gapLength: gapLength), paint);
  }

  @override
  bool shouldRepaint(_RoadPainter oldDelegate) {
    return oldDelegate.color != color ||
        oldDelegate.thickness != thickness ||
        oldDelegate.dashLength != dashLength ||
        oldDelegate.gapLength != gapLength ||
        oldDelegate.isLeftToRight != isLeftToRight;
  }
}
