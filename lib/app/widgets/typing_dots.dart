import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../theme/game_theme_context.dart';

class TypingDots extends StatelessWidget {
  const TypingDots({super.key, required this.typingShare});

  static const _dotCount = 3;
  static const _waveCount = 2;
  static const _dotDelay = 0.12;

  final double typingShare;

  double _liftShareFor(int dotIndex) {
    final wave = typingShare * _waveCount - _dotDelay * dotIndex;
    return math.max(0, math.sin(wave * 2 * math.pi));
  }

  @override
  Widget build(BuildContext context) {
    final spacing = context.gameSpacing;
    final dotSize = spacing.small;
    return Padding(
      padding: EdgeInsets.symmetric(vertical: spacing.small),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var dotIndex = 0; dotIndex < _dotCount; dotIndex++) ...[
            if (dotIndex > 0) SizedBox(width: spacing.extraSmall),
            Transform.translate(
              offset: Offset(0, -dotSize / 2 * _liftShareFor(dotIndex)),
              child: Container(
                width: dotSize,
                height: dotSize,
                decoration: BoxDecoration(
                  color: context.gameColors.mutedText,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
