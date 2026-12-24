import 'package:material_ui/material_ui.dart';

import '../theme/game_theme_context.dart';

class OutlinedText extends StatelessWidget {
  const OutlinedText(this.text, {super.key, required this.style});

  final String text;
  final TextStyle style;

  @override
  Widget build(BuildContext context) {
    final colors = context.gameColors;
    final strokePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = context.gameShapes.textStroke
      ..strokeJoin = StrokeJoin.round
      ..color = colors.ink;
    return Stack(
      alignment: Alignment.center,
      children: [
        Text(
          text,
          textAlign: TextAlign.center,
          style: style.copyWith(color: null, foreground: strokePaint),
        ),
        Text(
          text,
          textAlign: TextAlign.center,
          style: style.copyWith(color: colors.card),
        ),
      ],
    );
  }
}
