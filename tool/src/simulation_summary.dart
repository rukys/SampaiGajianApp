import 'package:sampai_gajian/core/content/ending_type.dart';
import 'package:sampai_gajian/core/engine/run_outcome.dart';

const _percentScale = 100;
const _percentiles = [10, 50, 90];

class SimulationSummary {
  SimulationSummary(List<RunOutcome> outcomes, {required this.failedRunCount})
    : _outcomes = List.unmodifiable(outcomes);

  final List<RunOutcome> _outcomes;
  final int failedRunCount;

  int get runCount => _outcomes.length;

  Map<EndingType?, int> get endingCounts {
    final counts = <EndingType?, int>{};
    for (final outcome in _outcomes) {
      counts[outcome.ending] = (counts[outcome.ending] ?? 0) + 1;
    }
    return counts;
  }

  List<String> describe() {
    if (_outcomes.isEmpty) {
      return ['Tidak ada ronde yang selesai. Gagal: $failedRunCount'];
    }
    final counts = endingCounts;
    final sortedMoney = [for (final outcome in _outcomes) outcome.finalMoneyRupiah]..sort();
    final sortedDebt = [for (final outcome in _outcomes) outcome.outstandingDebtRupiah]..sort();
    final totalStars = _outcomes.fold<int>(0, (total, outcome) => total + outcome.stars);
    return [
      'Ronde: $runCount, gagal: $failedRunCount',
      'Ending:',
      for (final ending in [...EndingType.values, null])
        if (counts.containsKey(ending))
          '  ${ending?.name ?? 'belum_selesai'}: ${counts[ending]} '
              '(${_percentOf(counts[ending] ?? 0)}%)',
      'Rata-rata bintang: ${(totalStars / runCount).toStringAsFixed(2)}',
      'Sisa uang ${_describePercentiles(sortedMoney)}',
      'Sisa utang ${_describePercentiles(sortedDebt)}',
    ];
  }

  String _percentOf(int count) => (count * _percentScale / runCount).toStringAsFixed(1);

  String _describePercentiles(List<int> sortedValues) {
    return [
      for (final percentile in _percentiles)
        'p$percentile=${sortedValues[(sortedValues.length - 1) * percentile ~/ _percentScale]}',
    ].join(', ');
  }
}
