// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_state.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GameState _$GameStateFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_GameState',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const [
        'level_id',
        'day_number',
        'phase',
        'stats',
        'salary_rupiah',
        'flags',
        'debt_ledger',
        'investments',
        'scheduled_follow_ups',
        'occurrences_by_event_id',
        'drawn_today_event_ids',
        'pending_event_ids',
        'routines',
        'covered_day_by_routine_id',
        'last_daily_action_day',
        'uses_by_daily_action_id',
        'goal_savings_rupiah',
        'reached_goal_count',
        'rng_state',
        'bet_rng_state',
        'ending',
      ],
    );
    final val = _GameState(
      levelId: $checkedConvert('level_id', (v) => LevelId.fromJson(v as String)),
      dayNumber: $checkedConvert('day_number', (v) => (v as num).toInt()),
      phase: $checkedConvert('phase', (v) => $enumDecode(_$DayPhaseEnumMap, v)),
      stats: $checkedConvert('stats', (v) => PlayerStats.fromJson(v as Map<String, dynamic>)),
      salaryRupiah: $checkedConvert('salary_rupiah', (v) => (v as num).toInt()),
      flags: $checkedConvert(
        'flags',
        (v) => (v as List<dynamic>?)?.map((e) => e as String).toList() ?? const <String>[],
      ),
      debtLedger: $checkedConvert(
        'debt_ledger',
        (v) => v == null ? const DebtLedger() : DebtLedger.fromJson(v as Map<String, dynamic>),
      ),
      investments: $checkedConvert(
        'investments',
        (v) =>
            (v as List<dynamic>?)
                ?.map((e) => Investment.fromJson(e as Map<String, dynamic>))
                .toList() ??
            const <Investment>[],
      ),
      scheduledFollowUps: $checkedConvert(
        'scheduled_follow_ups',
        (v) =>
            (v as List<dynamic>?)
                ?.map((e) => ScheduledFollowUp.fromJson(e as Map<String, dynamic>))
                .toList() ??
            const <ScheduledFollowUp>[],
      ),
      occurrencesByEventId: $checkedConvert(
        'occurrences_by_event_id',
        (v) =>
            (v as Map<String, dynamic>?)?.map((k, e) => MapEntry(k, (e as num).toInt())) ??
            const <String, int>{},
      ),
      drawnTodayEventIds: $checkedConvert(
        'drawn_today_event_ids',
        (v) =>
            (v as List<dynamic>?)?.map((e) => EventId.fromJson(e as String)).toList() ??
            const <EventId>[],
      ),
      pendingEventIds: $checkedConvert(
        'pending_event_ids',
        (v) =>
            (v as List<dynamic>?)?.map((e) => EventId.fromJson(e as String)).toList() ??
            const <EventId>[],
      ),
      routines: $checkedConvert(
        'routines',
        (v) =>
            (v as List<dynamic>?)
                ?.map((e) => DailyRoutine.fromJson(e as Map<String, dynamic>))
                .toList() ??
            const <DailyRoutine>[],
      ),
      coveredDayByRoutineId: $checkedConvert(
        'covered_day_by_routine_id',
        (v) =>
            (v as Map<String, dynamic>?)?.map((k, e) => MapEntry(k, (e as num).toInt())) ??
            const <String, int>{},
      ),
      lastDailyActionDay: $checkedConvert(
        'last_daily_action_day',
        (v) => (v as num?)?.toInt() ?? 0,
      ),
      usesByDailyActionId: $checkedConvert(
        'uses_by_daily_action_id',
        (v) =>
            (v as Map<String, dynamic>?)?.map((k, e) => MapEntry(k, (e as num).toInt())) ??
            const <String, int>{},
      ),
      goalSavingsRupiah: $checkedConvert('goal_savings_rupiah', (v) => (v as num?)?.toInt() ?? 0),
      reachedGoalCount: $checkedConvert('reached_goal_count', (v) => (v as num?)?.toInt() ?? 0),
      rngState: $checkedConvert('rng_state', (v) => (v as num).toInt()),
      betRngState: $checkedConvert('bet_rng_state', (v) => (v as num?)?.toInt() ?? 0),
      ending: $checkedConvert('ending', (v) => $enumDecodeNullable(_$EndingTypeEnumMap, v)),
    );
    return val;
  },
  fieldKeyMap: const {
    'levelId': 'level_id',
    'dayNumber': 'day_number',
    'salaryRupiah': 'salary_rupiah',
    'debtLedger': 'debt_ledger',
    'scheduledFollowUps': 'scheduled_follow_ups',
    'occurrencesByEventId': 'occurrences_by_event_id',
    'drawnTodayEventIds': 'drawn_today_event_ids',
    'pendingEventIds': 'pending_event_ids',
    'coveredDayByRoutineId': 'covered_day_by_routine_id',
    'lastDailyActionDay': 'last_daily_action_day',
    'usesByDailyActionId': 'uses_by_daily_action_id',
    'goalSavingsRupiah': 'goal_savings_rupiah',
    'reachedGoalCount': 'reached_goal_count',
    'rngState': 'rng_state',
    'betRngState': 'bet_rng_state',
  },
);

Map<String, dynamic> _$GameStateToJson(_GameState instance) => <String, dynamic>{
  'level_id': instance.levelId.toJson(),
  'day_number': instance.dayNumber,
  'phase': _$DayPhaseEnumMap[instance.phase]!,
  'stats': instance.stats.toJson(),
  'salary_rupiah': instance.salaryRupiah,
  'flags': instance.flags,
  'debt_ledger': instance.debtLedger.toJson(),
  'investments': instance.investments.map((e) => e.toJson()).toList(),
  'scheduled_follow_ups': instance.scheduledFollowUps.map((e) => e.toJson()).toList(),
  'occurrences_by_event_id': instance.occurrencesByEventId,
  'drawn_today_event_ids': instance.drawnTodayEventIds.map((e) => e.toJson()).toList(),
  'pending_event_ids': instance.pendingEventIds.map((e) => e.toJson()).toList(),
  'routines': instance.routines.map((e) => e.toJson()).toList(),
  'covered_day_by_routine_id': instance.coveredDayByRoutineId,
  'last_daily_action_day': instance.lastDailyActionDay,
  'uses_by_daily_action_id': instance.usesByDailyActionId,
  'goal_savings_rupiah': instance.goalSavingsRupiah,
  'reached_goal_count': instance.reachedGoalCount,
  'rng_state': instance.rngState,
  'bet_rng_state': instance.betRngState,
  'ending': _$EndingTypeEnumMap[instance.ending],
};

const _$DayPhaseEnumMap = {
  DayPhase.morning: 'morning',
  DayPhase.midday: 'midday',
  DayPhase.events: 'events',
  DayPhase.night: 'night',
};

const _$EndingTypeEnumMap = {
  EndingType.secure: 'secure',
  EndingType.gettingBy: 'getting_by',
  EndingType.inDebt: 'in_debt',
  EndingType.burnout: 'burnout',
  EndingType.estrangedFamily: 'estranged_family',
};
