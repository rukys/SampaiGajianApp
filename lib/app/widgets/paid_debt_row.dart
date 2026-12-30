import 'dart:ui' show lerpDouble;

import 'package:material_ui/material_ui.dart';

import '../../l10n/generated/app_localizations.dart';
import '../theme/game_motion.dart';
import '../theme/game_theme_context.dart';
import 'entrance_motion.dart';

class PaidDebtRow extends StatelessWidget {
  const PaidDebtRow({
    super.key,
    required this.lenderName,
    required this.amount,
    required this.isStampAnimated,
    required this.isReady,
  });

  static const _largestStamp = 2.4;

  final String lenderName;
  final String amount;
  final bool isStampAnimated;
  final bool isReady;

  @override
  Widget build(BuildContext context) {
    final typography = context.gameTypography;
    final spacing = context.gameSpacing;
    const stamp = _PaidStamp();
    return Semantics(
      container: true,
      label: AppLocalizations.of(context).debtPaidOffSemantics(lenderName, amount),
      excludeSemantics: true,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: spacing.extraSmall),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(lenderName, style: typography.titleMedium),
                  Text(
                    amount,
                    style: typography.bodyMedium.copyWith(
                      color: context.gameColors.mutedText,
                      decoration: TextDecoration.lineThrough,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(width: spacing.small),
            if (isStampAnimated)
              EntranceMotion(
                duration: GameMotion.paidStamp,
                delay: GameMotion.paidStampDelay,
                curve: GameMotion.paidStampCurve,
                isReady: isReady,
                builder: (context, share, child) => Opacity(
                  opacity: share,
                  child: Transform.scale(scale: lerpDouble(_largestStamp, 1, share), child: child),
                ),
                child: stamp,
              )
            else
              stamp,
          ],
        ),
      ),
    );
  }
}

class _PaidStamp extends StatelessWidget {
  const _PaidStamp();

  static const _tilt = -0.14;

  @override
  Widget build(BuildContext context) {
    final color = context.gameColors.goodText;
    final shapes = context.gameShapes;
    final spacing = context.gameSpacing;
    return Transform.rotate(
      angle: _tilt,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(shapes.radiusSmall),
          border: Border.all(color: color, width: shapes.outlineThick),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: spacing.small, vertical: spacing.extraSmall),
          child: Text(
            AppLocalizations.of(context).debtPaidOff.toUpperCase(),
            style: context.gameTypography.buttonLabel.copyWith(color: color),
          ),
        ),
      ),
    );
  }
}
