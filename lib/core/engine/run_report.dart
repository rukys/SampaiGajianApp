import '../content/event_category.dart';
import 'key_decision.dart';
import 'run_outcome.dart';

class RunReport {
  RunReport({
    required this.outcome,
    required Map<EventCategory, int> spendingRupiahByCategory,
    required this.totalInterestRupiah,
    required this.totalLateFeeRupiah,
    required this.gamblingLossRupiah,
    required this.investmentScamLossRupiah,
    required List<KeyDecision> keyDecisions,
    required this.closingLine,
  }) : spendingRupiahByCategory = Map.unmodifiable(spendingRupiahByCategory),
       keyDecisions = List.unmodifiable(keyDecisions);

  final RunOutcome outcome;
  final Map<EventCategory, int> spendingRupiahByCategory;
  final int totalInterestRupiah;
  final int totalLateFeeRupiah;
  final int gamblingLossRupiah;
  final int investmentScamLossRupiah;
  final List<KeyDecision> keyDecisions;
  final String? closingLine;
}
