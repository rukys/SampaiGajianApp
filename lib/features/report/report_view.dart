import 'package:material_ui/material_ui.dart';

import '../../app/assets/category_icons.dart';
import '../../app/formatting/rupiah_format.dart';
import '../../app/labels/game_labels.dart';
import '../../app/theme/game_theme_context.dart';
import '../../app/widgets/dashed_divider.dart';
import '../../app/widgets/game_card.dart';
import '../../app/widgets/labeled_amount_row.dart';
import '../../app/widgets/rolling_rupiah.dart';
import '../../core/content/content_bundle.dart';
import '../../core/engine/key_decision.dart';
import '../../core/engine/run_report.dart';
import '../../l10n/generated/app_localizations.dart';
import 'category_bar.dart';

class ReportView extends StatelessWidget {
  const ReportView({super.key, required this.report, required this.content});

  final RunReport report;
  final ContentBundle content;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final typography = context.gameTypography;
    final spacing = context.gameSpacing;
    final spending = report.spendingRupiahByCategory.entries.toList()
      ..sort((first, second) => second.value.compareTo(first.value));
    final largestSpending = spending.isEmpty ? 0 : spending.first.value;
    final losses = [
      (
        label: strings.interestAndFeesLabel,
        amount: report.totalInterestRupiah + report.totalLateFeeRupiah,
      ),
      (label: strings.gamblingLossLabel, amount: report.gamblingLossRupiah),
      (label: strings.scamLossLabel, amount: report.investmentScamLossRupiah),
    ];
    return GameCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(strings.reportSpendingTitle, style: typography.titleMedium),
          SizedBox(height: spacing.small),
          if (spending.isEmpty) Text(strings.reportNoSpending, style: typography.bodyMedium),
          for (final (index, MapEntry(key: category, value: amount)) in spending.indexed) ...[
            CategoryBar(
              iconPath: categoryIconPath(category),
              label: strings.categoryLabel(category),
              amountRupiah: amount,
              order: index,
              fraction: largestSpending == 0 ? 0 : amount / largestSpending,
            ),
            SizedBox(height: spacing.small),
          ],
          SizedBox(height: spacing.medium),
          Text(strings.reportTotalsTitle, style: typography.titleMedium),
          SizedBox(height: spacing.small),
          for (final (index, loss) in losses.indexed) ...[
            if (index > 0) const DashedDivider(),
            RollingRupiah(
              amountRupiah: loss.amount,
              startsAtZero: true,
              builder: (context, amount) => LabeledAmountRow(label: loss.label, amount: amount),
            ),
          ],
          SizedBox(height: spacing.medium),
          Text(strings.reportKeyDecisionsTitle, style: typography.titleMedium),
          if (report.keyDecisions.isEmpty)
            Text(strings.reportNoKeyDecisions, style: typography.bodyMedium),
          for (final decision in report.keyDecisions)
            Padding(
              padding: EdgeInsets.only(top: spacing.small),
              child: _KeyDecisionNote(decision: decision, content: content),
            ),
          if (report.closingLine case final closingLine?) ...[
            SizedBox(height: spacing.medium),
            Text(closingLine, style: typography.bodyLarge),
          ],
          SizedBox(height: spacing.medium),
          Text(strings.reportDisclaimer, style: typography.caption),
        ],
      ),
    );
  }
}

class _KeyDecisionNote extends StatelessWidget {
  const _KeyDecisionNote({required this.decision, required this.content});

  final KeyDecision decision;
  final ContentBundle content;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final typography = context.gameTypography;
    final colors = context.gameColors;
    final shapes = context.gameShapes;
    final card = content.eventCardOrNull(decision.eventId);
    final choices = card?.choices ?? const [];
    String labelAt(int index) => index < choices.length ? choices[index].label : '';
    final alternative = decision.alternativeOutcome;
    final alternativeEnding = alternative.ending;
    final alternativeEndingTitle = alternativeEnding == null
        ? ''
        : content.endingOrNull(alternativeEnding)?.title ?? '';
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.sheet,
        borderRadius: BorderRadius.circular(shapes.radiusMedium),
        border: Border.all(color: colors.ink, width: shapes.outlineThin),
      ),
      child: Padding(
        padding: EdgeInsets.all(context.gameSpacing.mediumSmall),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(card?.text ?? '', style: typography.bodyMedium),
            Text(
              strings.keyDecisionChosen(decision.dayNumber, labelAt(decision.chosenIndex)),
              style: typography.labelMedium,
            ),
            Text(
              strings.keyDecisionAlternative(
                labelAt(decision.alternativeIndex),
                alternativeEndingTitle,
                formatRupiah(alternative.finalMoneyRupiah),
                formatRupiah(alternative.outstandingDebtRupiah),
              ),
              style: typography.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}
