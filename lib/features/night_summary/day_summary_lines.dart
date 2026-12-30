import '../../app/assets/category_icons.dart';
import '../../app/assets/svg_assets.dart';
import '../../app/formatting/rupiah_format.dart';
import '../../core/content/content_bundle.dart';
import '../../core/content/event_category.dart';
import '../../core/content/fixed_expense.dart';
import '../../core/engine/personal_goal_rules.dart';
import '../../core/engine/run_log_entry.dart';
import '../../core/session/active_run.dart';
import '../../l10n/generated/app_localizations.dart';
import '../day/phone/settled_debts.dart';

typedef DaySummaryLine = ({String label, String amount, String iconPath});

List<DaySummaryLine> daySummaryLines({
  required ActiveRun run,
  required ContentBundle content,
  required AppLocalizations strings,
}) {
  final builder = _SummaryLineBuilder(run: run, content: content, strings: strings);
  final dayNumber = run.state.dayNumber;
  return [
    for (final entry in run.logEntries.where((entry) => entry.dayNumber == dayNumber))
      ?builder.lineOrNull(entry),
  ];
}

class _SummaryLineBuilder {
  _SummaryLineBuilder({required ActiveRun run, required this.content, required this.strings})
    : _lenderNames = lenderNamesByDebtNumber(run, content),
      _expenseLabels = {
        for (final expense
            in content.levelOrNull(run.state.levelId)?.fixedExpenses ?? const <FixedExpense>[])
          expense.id: expense.label,
      },
      _goalTitle = _goalTitleOf(run, content);

  static String _goalTitleOf(ActiveRun run, ContentBundle content) {
    final level = content.levelOrNull(run.state.levelId);
    return level == null ? '' : reachedGoals(run.state, level, content).lastOrNull?.title ?? '';
  }

  final ContentBundle content;
  final AppLocalizations strings;
  final Map<int, String> _lenderNames;
  final Map<String, String> _expenseLabels;
  final String _goalTitle;

  String _lenderOf(int debtNumber) => _lenderNames[debtNumber] ?? '';

  DaySummaryLine? lineOrNull(RunLogEntry entry) {
    return switch (entry) {
      DayStarted() || CardDrawn() || ForcedEventScheduled() || BetSettled() || RunEnded() => null,
      RoutineFollowed() => _routineLineOrNull(entry),
      DailyActionTaken() => _dailyActionLineOrNull(entry),
      GoalDeposited(:final amountRupiah) => (
        label: strings.summaryGoalDeposit,
        amount: formatRupiahChange(-amountRupiah),
        iconPath: SvgAssets.piggyBank,
      ),
      GoalReached(:final category, :final priceRupiah) => (
        label: strings.summaryGoalReached(_goalTitle),
        amount: formatRupiah(priceRupiah),
        iconPath: categoryIconPath(category),
      ),
      GoalSavingsWithdrawn(:final amountRupiah) => (
        label: strings.summaryGoalWithdrawn,
        amount: formatRupiahChange(amountRupiah),
        iconPath: SvgAssets.piggyBank,
      ),
      GoalSavingsReturned(:final amountRupiah) => (
        label: strings.summaryGoalReturned,
        amount: formatRupiahChange(amountRupiah),
        iconPath: SvgAssets.piggyBank,
      ),
      SalaryReceived(:final amountRupiah) => (
        label: strings.summarySalary,
        amount: formatRupiahChange(amountRupiah),
        iconPath: SvgAssets.money,
      ),
      FixedExpensePaid(:final expenseId, :final category, :final amountRupiah) => (
        label: _expenseLabels[expenseId] ?? expenseId,
        amount: formatRupiahChange(-amountRupiah),
        iconPath: categoryIconPath(category),
      ),
      ChoiceMade() => _choiceLineOrNull(entry),
      LoanTaken(:final debtNumber, :final receivedRupiah) => (
        label: strings.summaryLoan(_lenderOf(debtNumber)),
        amount: formatRupiahChange(receivedRupiah),
        iconPath: categoryIconPath(EventCategory.debt),
      ),
      InvestmentCollapsed(:final schemeId, :final lostRupiah) => (
        label: strings.summaryInvestmentLost(
          content.investmentSchemeOrNull(schemeId)?.name ?? schemeId.value,
        ),
        amount: formatRupiah(lostRupiah),
        iconPath: categoryIconPath(EventCategory.investmentScam),
      ),
      InterestCharged(:final debtNumber, :final amountRupiah) => (
        label: strings.summaryInterest(_lenderOf(debtNumber)),
        amount: formatRupiah(amountRupiah),
        iconPath: categoryIconPath(EventCategory.debt),
      ),
      LateFeeCharged(:final debtNumber, :final amountRupiah) => (
        label: strings.summaryLateFee(_lenderOf(debtNumber)),
        amount: formatRupiah(amountRupiah),
        iconPath: categoryIconPath(EventCategory.debt),
      ),
      DebtRepaid(:final debtNumber, :final amountRupiah, :final remainingInstallments) => (
        label: remainingInstallments > 0
            ? strings.summaryInstallmentPaid(_lenderOf(debtNumber), remainingInstallments)
            : strings.summaryRepaid(_lenderOf(debtNumber)),
        amount: formatRupiahChange(-amountRupiah),
        iconPath: categoryIconPath(EventCategory.debt),
      ),
      DebtPaymentMissed(:final debtNumber, :final amountDueRupiah) => (
        label: strings.summaryMissed(_lenderOf(debtNumber)),
        amount: formatRupiah(amountDueRupiah),
        iconPath: categoryIconPath(EventCategory.debt),
      ),
      CreditScoreChanged(:final newScore) => (
        label: strings.summaryCreditScore(newScore),
        amount: '',
        iconPath: categoryIconPath(EventCategory.debt),
      ),
    };
  }

  DaySummaryLine? _routineLineOrNull(RoutineFollowed entry) {
    if (!entry.isBroke && entry.moneyDeltaRupiah == 0) {
      return null;
    }
    return (
      label: entry.isBroke ? strings.summaryRoutineBroke(entry.label) : entry.label,
      amount: entry.isBroke ? '' : formatRupiahChange(entry.moneyDeltaRupiah),
      iconPath: categoryIconPath(entry.category),
    );
  }

  DaySummaryLine? _dailyActionLineOrNull(DailyActionTaken entry) {
    if (entry.moneyDeltaRupiah == 0) {
      return null;
    }
    return (
      label: content.dailyActionOrNull(entry.actionId)?.label ?? entry.actionId.value,
      amount: formatRupiahChange(entry.moneyDeltaRupiah),
      iconPath: categoryIconPath(entry.category),
    );
  }

  DaySummaryLine? _choiceLineOrNull(ChoiceMade entry) {
    if (entry.moneyDeltaRupiah == 0) {
      return null;
    }
    final choices = content.eventCardOrNull(entry.eventId)?.choices ?? const [];
    final label = entry.choiceIndex < choices.length ? choices[entry.choiceIndex].label : '';
    return (
      label: label,
      amount: formatRupiahChange(entry.moneyDeltaRupiah),
      iconPath: categoryIconPath(entry.spendingCategory),
    );
  }
}
