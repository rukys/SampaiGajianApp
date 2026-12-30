import '../content/content_bundle.dart';
import '../content/content_ids.dart';
import '../content/day_phase.dart';
import '../content/level_definition.dart';
import '../content/scheduled_event.dart';
import '../rng/run_rng.dart';
import 'day_cycle.dart';
import 'game_state.dart';
import 'player_stats.dart';
import 'run_log_entry.dart';
import 'scheduled_follow_up.dart';

const _betSeedOffset = 0x5EED;

enum RunStartFailure { levelNotFound, missingOfficialData }

sealed class RunStartResult {
  const RunStartResult();
}

final class RunStarted extends RunStartResult {
  const RunStarted({required this.state, required this.logEntries});

  final GameState state;
  final List<RunLogEntry> logEntries;
}

final class RunStartFailed extends RunStartResult {
  const RunStartFailed(this.reason);

  final RunStartFailure reason;
}

RunStartResult startRun({
  required ContentBundle content,
  required LevelId levelId,
  required int seed,
}) {
  final level = content.levelOrNull(levelId);
  if (level == null) {
    return const RunStartFailed(RunStartFailure.levelNotFound);
  }
  final salaryRupiah = level.salaryRupiah;
  if (salaryRupiah == null || _isMissingOfficialData(level, content)) {
    return const RunStartFailed(RunStartFailure.missingOfficialData);
  }
  final rng = RunRng.fromSeed(seed);
  final firstDay = beginDay(
    state: _initialState(
      level,
      salaryRupiah,
      seed,
    ).copyWith(scheduledFollowUps: _scheduledEventsOf(level, rng)),
    content: content,
    level: level,
    rng: rng,
  );
  return RunStarted(
    state: firstDay.state.copyWith(rngState: rng.state),
    logEntries: firstDay.logEntries,
  );
}

List<ScheduledFollowUp> _scheduledEventsOf(LevelDefinition level, RunRng rng) {
  return [
    for (final event in level.scheduledEvents)
      ScheduledFollowUp(
        eventId: _pickedEventId(event, rng),
        dueDay: event.minDay == event.maxDay
            ? event.minDay
            : rng.nextIntInRange(min: event.minDay, max: event.maxDay),
      ),
  ];
}

EventId _pickedEventId(ScheduledEvent event, RunRng rng) {
  final possibleEventIds = event.possibleEventIds;
  return possibleEventIds.length == 1
      ? event.eventId
      : possibleEventIds[rng.nextIntBelow(possibleEventIds.length)];
}

GameState _initialState(LevelDefinition level, int salaryRupiah, int seed) {
  final startingStats = level.startingStats;
  return GameState(
    levelId: level.id,
    dayNumber: paydayNumber,
    phase: DayPhase.morning,
    stats: PlayerStats(
      moneyRupiah: startingStats.moneyRupiah,
      energy: clampStat(startingStats.energy),
      mood: clampStat(startingStats.mood),
      relationships: clampStat(startingStats.relationships),
    ),
    salaryRupiah: salaryRupiah,
    flags: level.startingFlags.toSet().toList()..sort(),
    rngState: RunRng.fromSeed(seed).state,
    betRngState: RunRng.fromSeed(seed + _betSeedOffset).nextUint32(),
  );
}

bool _isMissingOfficialData(LevelDefinition level, ContentBundle content) {
  final hasMissingExpense = level.fixedExpenses.any((expense) => expense.amountRupiah == null);
  final hasMissingLoanRate = content.loanProducts.any(
    (product) =>
        product.interestRatePerMillionPerDay == null || product.lateFeeRatePerMillionPerDay == null,
  );
  return hasMissingExpense || hasMissingLoanRate;
}
