import 'dart:ui' show lerpDouble;

import 'package:material_ui/material_ui.dart';

import '../../l10n/generated/app_localizations.dart';
import '../theme/game_motion.dart';
import '../theme/game_theme_context.dart';
import 'entrance_motion.dart';
import 'stamp_label.dart';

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
    final stamp = StampLabel(text: AppLocalizations.of(context).debtPaidOff);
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
