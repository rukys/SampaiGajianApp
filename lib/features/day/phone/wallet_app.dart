import 'package:material_ui/material_ui.dart';

import '../../../app/formatting/rupiah_format.dart';
import '../../../app/theme/game_theme_context.dart';
import '../../../app/widgets/credit_score_meter.dart';
import '../../../app/widgets/dashed_divider.dart';
import '../../../app/widgets/debt_row.dart';
import '../../../app/widgets/labeled_amount_row.dart';
import '../../../app/widgets/paid_debt_row.dart';
import '../../../app/widgets/rolling_rupiah.dart';
import '../../../core/content/content_bundle.dart';
import '../../../core/session/active_run.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../night_summary/day_summary_lines.dart';
import 'settled_debts.dart';

class WalletApp extends StatelessWidget {
  const WalletApp({
    super.key,
    required this.run,
    required this.content,
    this.stampedDebtNumbers = const {},
    this.isCovered = false,
  });

  final ActiveRun run;
  final ContentBundle content;
  final Set<int> stampedDebtNumbers;
  final bool isCovered;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final typography = context.gameTypography;
    final spacing = context.gameSpacing;
    final state = run.state;
    final creditScore = state.stats.creditScore;
    final settledDebts = debtsSettledToday(run, content);
    final lines = daySummaryLines(run: run, content: content, strings: strings);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(strings.walletBalanceLabel, style: typography.labelMedium),
        RollingRupiah(
          amountRupiah: state.stats.moneyRupiah,
          builder: (context, amount) => Text(
            amount,
            style: typography.displayMedium,
            semanticsLabel: formatRupiah(state.stats.moneyRupiah),
          ),
        ),
        if (creditScore != null) ...[
          SizedBox(height: spacing.medium),
          CreditScoreMeter(
            score: creditScore,
            worstScore: content.creditScoreRules.worstScore,
            label: strings.creditScoreLabel,
          ),
        ],
        SizedBox(height: spacing.medium),
        Text(strings.walletDebtsTitle, style: typography.titleMedium),
        SizedBox(height: spacing.small),
        for (final debt in settledDebts)
          PaidDebtRow(
            key: ValueKey(debt.debtNumber),
            lenderName: debt.lenderName,
            amount: formatRupiah(debt.amountRupiah),
            isStampAnimated: !stampedDebtNumbers.contains(debt.debtNumber),
            isReady: !isCovered,
          ),
        if (!state.debtLedger.hasDebts && settledDebts.isEmpty)
          Text(strings.walletNoDebt, style: typography.bodyMedium),
        for (final (index, debt) in state.debtLedger.debts.indexed) ...[
          if (index > 0) SizedBox(height: spacing.small),
          DebtRow(
            lenderName: debt.lenderName,
            remainingAmount: formatRupiah(debt.outstandingRupiah),
            interestText: strings.debtInterestSoFar(
              formatRupiah(debt.interestRupiah + debt.lateFeeRupiah),
            ),
            dueText: debt.isLastInstallment
                ? strings.dueOnDay(debt.dueDay)
                : strings.installmentDueOnDay(
                    formatRupiah(debt.amountDueRupiah),
                    debt.dueDay,
                    debt.remainingInstallments,
                  ),
            isOverdue: debt.isOverdueOn(state.dayNumber),
          ),
        ],
        if (state.investments.isNotEmpty) ...[
          SizedBox(height: spacing.medium),
          Text(strings.walletInvestmentsTitle, style: typography.titleMedium),
          for (final investment in state.investments) ...[
            LabeledAmountRow(
              label: investment.schemeName,
              amount: formatRupiah(investment.shownBalanceRupiahOn(state.dayNumber)),
            ),
            Text(
              strings.walletInvestmentNote(formatRupiah(investment.depositedRupiah)),
              style: typography.caption.copyWith(color: context.gameColors.mutedText),
            ),
          ],
        ],
        SizedBox(height: spacing.medium),
        Text(strings.walletTodayTitle, style: typography.titleMedium),
        SizedBox(height: spacing.small),
        if (lines.isEmpty) Text(strings.summaryNoMoneyChange, style: typography.bodyMedium),
        for (final (index, line) in lines.indexed) ...[
          if (index > 0) const DashedDivider(),
          LabeledAmountRow(label: line.label, amount: line.amount),
        ],
      ],
    );
  }
}
