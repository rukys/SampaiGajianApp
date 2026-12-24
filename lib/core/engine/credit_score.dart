import '../content/credit_score_rules.dart';
import 'player_stats.dart';
import 'run_log_entry.dart';

class CreditScoreChange {
  const CreditScoreChange({required this.stats, this.logEntries = const []});

  final PlayerStats stats;
  final List<RunLogEntry> logEntries;
}

CreditScoreChange creditScoreAfterFirstLoan({
  required PlayerStats stats,
  required CreditScoreRules rules,
  required int dayNumber,
}) {
  if (stats.creditScore != null) {
    return CreditScoreChange(stats: stats);
  }
  return CreditScoreChange(
    stats: stats.copyWith(creditScore: rules.startingScore),
    logEntries: [
      RunLogEntry.creditScoreChanged(dayNumber: dayNumber, newScore: rules.startingScore),
    ],
  );
}

CreditScoreChange creditScoreAfterMissedPayments({
  required PlayerStats stats,
  required CreditScoreRules rules,
  required int missedPaymentCount,
  required int dayNumber,
}) {
  final previousScore = stats.creditScore ?? rules.startingScore;
  final worsenedScore = previousScore + rules.latePaymentIncrease * missedPaymentCount;
  final newScore = worsenedScore.clamp(rules.bestScore, rules.worstScore);
  if (missedPaymentCount == 0 || newScore == stats.creditScore) {
    return CreditScoreChange(stats: stats);
  }
  return CreditScoreChange(
    stats: stats.copyWith(creditScore: newScore),
    logEntries: [
      RunLogEntry.creditScoreChanged(
        dayNumber: dayNumber,
        previousScore: stats.creditScore,
        newScore: newScore,
      ),
    ],
  );
}
