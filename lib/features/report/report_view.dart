import 'package:material_ui/material_ui.dart';

import '../../app/formatting/rupiah_format.dart';
import '../../app/labels/game_labels.dart';
import '../../app/theme/game_theme_context.dart';
import '../../app/widgets/labeled_amount_row.dart';
import '../../app/widgets/simple_card.dart';
import '../../core/content/content_bundle.dart';
import '../../core/engine/key_decision.dart';
import '../../core/engine/run_report.dart';
import '../../l10n/generated/app_localizations.dart';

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
    return SimpleCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(strings.reportTitle, style: typography.titleLarge),
          SizedBox(height: spacing.small),
          Text(strings.reportSpendingTitle, style: typography.titleMedium),
          for (final MapEntry(key: category, value: amount) in spending)
            LabeledAmountRow(label: strings.categoryLabel(category), amount: formatRupiah(amount)),
          SizedBox(height: spacing.medium),
          Text(strings.reportKeyDecisionsTitle, style: typography.titleMedium),
          if (report.keyDecisions.isEmpty)
            Text(strings.reportNoKeyDecisions, style: typography.bodyMedium),
          for (final decision in report.keyDecisions)
            Padding(
              padding: EdgeInsets.only(top: spacing.small),
              child: SimpleCard(
                color: context.gameColors.sheet,
                child: _KeyDecisionText(decision: decision, content: content),
              ),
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

class _KeyDecisionText extends StatelessWidget {
  const _KeyDecisionText({required this.decision, required this.content});

  final KeyDecision decision;
  final ContentBundle content;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final typography = context.gameTypography;
    final card = content.eventCardOrNull(decision.eventId);
    final choices = card?.choices ?? const [];
    String labelAt(int index) => index < choices.length ? choices[index].label : '';
    final alternative = decision.alternativeOutcome;
    final alternativeEnding = alternative.ending;
    final alternativeEndingTitle = alternativeEnding == null
        ? ''
        : content.endingOrNull(alternativeEnding)?.title ?? '';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(card?.text ?? '', style: typography.bodyMedium),
        Text(
          strings.keyDecisionChosen(decision.dayNumber, labelAt(decision.chosenIndex)),
          style: typography.bodyMedium,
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
    );
  }
}
