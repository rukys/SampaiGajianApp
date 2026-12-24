import 'package:material_ui/material_ui.dart';

import '../../l10n/generated/app_localizations.dart';
import '../theme/game_theme_context.dart';

class DebtRow extends StatelessWidget {
  const DebtRow({
    super.key,
    required this.lenderName,
    required this.remainingAmount,
    required this.interestText,
    required this.dueText,
    required this.isOverdue,
  });

  final String lenderName;
  final String remainingAmount;
  final String interestText;
  final String dueText;
  final bool isOverdue;

  @override
  Widget build(BuildContext context) {
    final typography = context.gameTypography;
    final spacing = context.gameSpacing;
    return Padding(
      padding: EdgeInsets.symmetric(vertical: spacing.extraSmall),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            spacing: spacing.small,
            children: [
              Text(lenderName, style: typography.titleMedium),
              Text(remainingAmount, style: typography.titleMedium),
            ],
          ),
          Text(
            interestText,
            style: typography.caption.copyWith(color: context.gameColors.mutedText),
          ),
          Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: spacing.small,
            runSpacing: spacing.extraSmall,
            children: [
              Text(dueText, style: typography.caption),
              if (isOverdue) const _OverdueTag(),
            ],
          ),
        ],
      ),
    );
  }
}

class _OverdueTag extends StatelessWidget {
  const _OverdueTag();

  @override
  Widget build(BuildContext context) {
    final colors = context.gameColors;
    final spacing = context.gameSpacing;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.danger,
        borderRadius: BorderRadius.circular(context.gameShapes.radiusSmall),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: spacing.small, vertical: spacing.extraSmall),
        child: Text(
          AppLocalizations.of(context).overdueTag,
          style: context.gameTypography.labelMedium.copyWith(color: colors.card),
        ),
      ),
    );
  }
}
