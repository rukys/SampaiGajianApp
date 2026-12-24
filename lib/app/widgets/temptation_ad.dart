import 'package:material_ui/material_ui.dart';

import '../../l10n/generated/app_localizations.dart';
import '../theme/game_theme_context.dart';
import 'dashed_path.dart';

class TemptationAd extends StatelessWidget {
  const TemptationAd({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = context.gameColors;
    final shapes = context.gameShapes;
    final spacing = context.gameSpacing;
    return CustomPaint(
      painter: _DashedCardPainter(
        fillColor: colors.adGrey,
        inkColor: colors.ink,
        outlineWidth: shapes.outlineThin,
        radius: shapes.radiusLarge,
        dashLength: shapes.dashLength,
        gapLength: shapes.dashGap,
      ),
      child: Padding(
        padding: EdgeInsets.all(spacing.cardPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Align(alignment: Alignment.centerLeft, child: _AdLabel()),
            SizedBox(height: spacing.small),
            child,
          ],
        ),
      ),
    );
  }
}

class _AdLabel extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final colors = context.gameColors;
    final shapes = context.gameShapes;
    final spacing = context.gameSpacing;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.card,
        borderRadius: BorderRadius.circular(shapes.radiusSmall),
        border: Border.all(color: colors.ink, width: shapes.outlineThin),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: spacing.small, vertical: spacing.extraSmall),
        child: Text(AppLocalizations.of(context).adLabel, style: context.gameTypography.caption),
      ),
    );
  }
}

class _DashedCardPainter extends CustomPainter {
  const _DashedCardPainter({
    required this.fillColor,
    required this.inkColor,
    required this.outlineWidth,
    required this.radius,
    required this.dashLength,
    required this.gapLength,
  });

  final Color fillColor;
  final Color inkColor;
  final double outlineWidth;
  final double radius;
  final double dashLength;
  final double gapLength;

  @override
  void paint(Canvas canvas, Size size) {
    final card = RRect.fromRectAndRadius(Offset.zero & size, Radius.circular(radius));
    final outline = Paint()
      ..color = inkColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = outlineWidth;
    canvas
      ..drawRRect(card, Paint()..color = fillColor)
      ..drawPath(
        dashedPath(Path()..addRRect(card), dashLength: dashLength, gapLength: gapLength),
        outline,
      );
  }

  @override
  bool shouldRepaint(_DashedCardPainter oldDelegate) {
    return oldDelegate.fillColor != fillColor ||
        oldDelegate.inkColor != inkColor ||
        oldDelegate.outlineWidth != outlineWidth ||
        oldDelegate.radius != radius ||
        oldDelegate.dashLength != dashLength ||
        oldDelegate.gapLength != gapLength;
  }
}
