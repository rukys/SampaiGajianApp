import 'package:sampai_gajian/core/content/ending_type.dart';

import 'simulated_run.dart';

const _percentScale = 100;
const _percentiles = [10, 50, 90];

class SimulationSummary {
  SimulationSummary(SimulationBatch batch)
    : _runs = List.unmodifiable(batch.runs),
      failedRunCount = batch.failedRunCount;

  final List<SimulatedRun> _runs;
  final int failedRunCount;

  int get runCount => _runs.length;

  double endingPercent(EndingType? ending) => _endingPercentOf(_runs, ending);

  double get finishedMonthPercent {
    const earlyEndings = [EndingType.burnout, EndingType.estrangedFamily];
    return [
      for (final ending in EndingType.values)
        if (!earlyEndings.contains(ending)) endingPercent(ending),
    ].fold<double>(0, (total, percent) => total + percent);
  }

  List<SimulatedRun> get temptedRuns =>
      _runs.where((run) => run.temptationsTaken > 0).toList(growable: false);

  double get goalReachedPercent => _runs.isEmpty
      ? 0
      : _runs.where((run) => run.hasReachedGoal).length * _percentScale / runCount;

  double endingPercentWhenTempted(EndingType ending) => _endingPercentOf(temptedRuns, ending);

  int finalMoneyPercentileRupiah(int percentile) =>
      _percentileOf(_runs.map((run) => run.outcome.finalMoneyRupiah), percentile);

  List<String> describe() {
    if (_runs.isEmpty) {
      return ['Tidak ada ronde yang selesai. Gagal: $failedRunCount'];
    }
    final totalStars = _runs.fold<int>(0, (total, run) => total + run.outcome.stars);
    return [
      'Ronde: $runCount, gagal: $failedRunCount',
      'Ending: ${_describeEndings(_runs)}',
      'Ronde yang mengambil godaan: ${temptedRuns.length}, ending: ${_describeEndings(temptedRuns)}',
      'Rata-rata bintang: ${(totalStars / runCount).toStringAsFixed(2)}',
      'Kartu ${_describePercentiles((run) => run.cardCount)}, '
          'berbeda ${_describePercentiles((run) => run.distinctCardCount)}',
      'Keinginan tercapai: ${goalReachedPercent.toStringAsFixed(1)}%',
      'Hari terakhir ${_describePercentiles((run) => run.finalDayNumber)}',
      'Sisa uang ${_describePercentiles((run) => run.outcome.finalMoneyRupiah)}',
      'Sisa utang ${_describePercentiles((run) => run.outcome.outstandingDebtRupiah)}',
      'Tenaga akhir ${_describePercentiles((run) => run.finalStats.energy)}',
      'Mental akhir ${_describePercentiles((run) => run.finalStats.mood)}',
      'Hubungan akhir ${_describePercentiles((run) => run.finalStats.relationships)}',
    ];
  }

  String _describePercentiles(int Function(SimulatedRun run) valueOf) {
    return [
      for (final percentile in _percentiles)
        'p$percentile=${_percentileOf(_runs.map(valueOf), percentile)}',
    ].join(', ');
  }
}

String _describeEndings(List<SimulatedRun> runs) {
  return [
    for (final ending in [...EndingType.values, null])
      if (runs.any((run) => run.outcome.ending == ending))
        '${ending?.name ?? 'belum_selesai'} ${_endingPercentOf(runs, ending).toStringAsFixed(1)}%',
  ].join(', ');
}

double _endingPercentOf(List<SimulatedRun> runs, EndingType? ending) {
  if (runs.isEmpty) {
    return 0;
  }
  return runs.where((run) => run.outcome.ending == ending).length * _percentScale / runs.length;
}

int _percentileOf(Iterable<int> values, int percentile) {
  final sortedValues = values.toList()..sort();
  return sortedValues[(sortedValues.length - 1) * percentile ~/ _percentScale];
}
