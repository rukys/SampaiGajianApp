import 'package:material_ui/material_ui.dart';

import '../theme/game_theme_context.dart';
import 'dashed_path.dart';

class DashedDivider extends StatelessWidget {
  const DashedDivider({super.key});

  @override
  Widget build(BuildContext context) {
    final shapes = context.gameShapes;
    return Padding(
      padding: EdgeInsets.symmetric(vertical: context.gameSpacing.small),
      child: SizedBox(
        height: shapes.dividerThickness,
        width: double.infinity,
        child: CustomPaint(
          painter: _DashedLinePainter(
            color: context.gameColors.mutedText,
            thickness: shapes.dividerThickness,
            dashLength: shapes.dashLength,
            gapLength: shapes.dashGap,
          ),
        ),
      ),
    );
  }
}

class _DashedLinePainter extends CustomPainter {
  const _DashedLinePainter({
    required this.color,
    required this.thickness,
    required this.dashLength,
    required this.gapLength,
  });

  final Color color;
  final double thickness;
  final double dashLength;
  final double gapLength;

  @override
  void paint(Canvas canvas, Size size) {
    final centerY = size.height / 2;
    final line = Path()
      ..moveTo(0, centerY)
      ..lineTo(size.width, centerY);
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = thickness;
    canvas.drawPath(dashedPath(line, dashLength: dashLength, gapLength: gapLength), paint);
  }

  @override
  bool shouldRepaint(_DashedLinePainter oldDelegate) {
    return oldDelegate.color != color ||
        oldDelegate.thickness != thickness ||
        oldDelegate.dashLength != dashLength ||
        oldDelegate.gapLength != gapLength;
  }
}
