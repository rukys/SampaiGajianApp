import '../content/ending_type.dart';

class RunOutcome {
  const RunOutcome({
    required this.ending,
    required this.stars,
    required this.finalMoneyRupiah,
    required this.outstandingDebtRupiah,
  });

  final EndingType? ending;
  final int stars;
  final int finalMoneyRupiah;
  final int outstandingDebtRupiah;

  int get netWorthRupiah => finalMoneyRupiah - outstandingDebtRupiah;
}
