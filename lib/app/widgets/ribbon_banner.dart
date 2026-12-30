import 'package:material_ui/material_ui.dart';

import '../theme/game_theme_context.dart';
import 'outlined_text.dart';

const _largestEndingTextScale = 1.4;

enum RibbonTone { accent, neutral }

enum RibbonSize { title, display, ending }

class RibbonBanner extends StatelessWidget {
  const RibbonBanner({
    super.key,
    required this.text,
    this.tone = RibbonTone.accent,
    this.size = RibbonSize.title,
  });

  final String text;
  final RibbonTone tone;
  final RibbonSize size;

  @override
  Widget build(BuildContext context) {
    final colors = context.gameColors;
    final shapes = context.gameShapes;
    final sizes = context.gameSizes;
    final spacing = context.gameSpacing;
    final typography = context.gameTypography;
    final style = switch (size) {
      RibbonSize.title => typography.titleLarge,
      RibbonSize.display => typography.displayMedium,
      RibbonSize.ending => typography.displayLarge,
    };
    final (bandColor, tailColor) = switch (tone) {
      RibbonTone.accent => (colors.accent, colors.accentDepth),
      RibbonTone.neutral => (colors.sceneNightCard, colors.ink),
    };
    return Semantics(
      container: true,
      header: true,
      label: text,
      excludeSemantics: true,
      child: CustomPaint(
        painter: _RibbonPainter(
          bandColor: bandColor,
          tailColor: tailColor,
          inkColor: colors.ink,
          outlineWidth: shapes.outlineThick,
          tailWidth: sizes.ribbonTail,
          drop: sizes.ribbonDrop,
          notch: sizes.ribbonNotch,
        ),
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            sizes.ribbonTail + spacing.mediumSmall,
            spacing.small,
            sizes.ribbonTail + spacing.mediumSmall,
            sizes.ribbonDrop + spacing.small,
          ),
          child: MediaQuery.withClampedTextScaling(
            maxScaleFactor: size == RibbonSize.ending ? _largestEndingTextScale : double.infinity,
            child: OutlinedText(text.toUpperCase(), style: style),
          ),
        ),
      ),
    );
  }
}

class _RibbonPainter extends CustomPainter {
  const _RibbonPainter({
    required this.bandColor,
    required this.tailColor,
    required this.inkColor,
    required this.outlineWidth,
    required this.tailWidth,
    required this.drop,
    required this.notch,
  });

  final Color bandColor;
  final Color tailColor;
  final Color inkColor;
  final double outlineWidth;
  final double tailWidth;
  final double drop;
  final double notch;

  @override
  void paint(Canvas canvas, Size size) {
    final outline = Paint()
      ..color = inkColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = outlineWidth
      ..strokeJoin = StrokeJoin.round;
    final tailFill = Paint()..color = tailColor;
    final foldFill = Paint()..color = inkColor;
    final bandFill = Paint()..color = bandColor;
    for (final isLeft in [true, false]) {
      final tail = _tailPath(size, isLeft: isLeft);
      canvas
        ..drawPath(tail, tailFill)
        ..drawPath(tail, outline);
      final fold = _foldPath(size, isLeft: isLeft);
      canvas
        ..drawPath(fold, foldFill)
        ..drawPath(fold, outline);
    }
    final band = Rect.fromLTRB(tailWidth, 0, size.width - tailWidth, size.height - drop);
    canvas
      ..drawRect(band, bandFill)
      ..drawRect(band, outline);
  }

  Path _tailPath(Size size, {required bool isLeft}) {
    final middleY = (drop + size.height) / 2;
    final points = [
      Offset(0, drop),
      Offset(tailWidth, drop),
      Offset(tailWidth, size.height),
      Offset(0, size.height),
      Offset(notch, middleY),
    ];
    return Path()..addPolygon(_mirrored(points, size, isLeft: isLeft), true);
  }

  Path _foldPath(Size size, {required bool isLeft}) {
    final points = [
      Offset(tailWidth, size.height - drop),
      Offset(tailWidth, size.height),
      Offset(tailWidth + drop, size.height - drop),
    ];
    return Path()..addPolygon(_mirrored(points, size, isLeft: isLeft), true);
  }

  List<Offset> _mirrored(List<Offset> points, Size size, {required bool isLeft}) {
    if (isLeft) {
      return points;
    }
    return [for (final point in points) Offset(size.width - point.dx, point.dy)];
  }

  @override
  bool shouldRepaint(_RibbonPainter oldDelegate) {
    return oldDelegate.bandColor != bandColor ||
        oldDelegate.tailColor != tailColor ||
        oldDelegate.inkColor != inkColor ||
        oldDelegate.outlineWidth != outlineWidth ||
        oldDelegate.tailWidth != tailWidth ||
        oldDelegate.drop != drop ||
        oldDelegate.notch != notch;
  }
}
