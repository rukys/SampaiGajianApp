// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'level_definition.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LevelDefinition _$LevelDefinitionFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_LevelDefinition',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const [
        'id',
        'number',
        'character_name',
        'character_summary',
        'portrait',
        'expressions',
        'unlock_after_level_id',
        'days_per_run',
        'salary_rupiah',
        'salary_source_id',
        'fixed_expenses',
        'starting_stats',
        'starting_flags',
        'starting_routines',
        'scheduled_events',
        'day_plan',
        'exhausted_event_id',
        'tuning_notes',
      ],
    );
    final val = _LevelDefinition(
      id: $checkedConvert('id', (v) => LevelId.fromJson(v as String)),
      number: $checkedConvert('number', (v) => (v as num).toInt()),
      characterName: $checkedConvert('character_name', (v) => v as String),
      characterSummary: $checkedConvert('character_summary', (v) => v as String?),
      portrait: $checkedConvert('portrait', (v) => v as String?),
      expressions: $checkedConvert(
        'expressions',
        (v) => v == null ? null : CharacterExpressions.fromJson(v as Map<String, dynamic>),
      ),
      unlockAfterLevelId: $checkedConvert(
        'unlock_after_level_id',
        (v) => v == null ? null : LevelId.fromJson(v as String),
      ),
      daysPerRun: $checkedConvert('days_per_run', (v) => (v as num).toInt()),
      salaryRupiah: $checkedConvert('salary_rupiah', (v) => (v as num?)?.toInt()),
      salarySourceId: $checkedConvert(
        'salary_source_id',
        (v) => v == null ? null : SourceId.fromJson(v as String),
      ),
      fixedExpenses: $checkedConvert(
        'fixed_expenses',
        (v) =>
            (v as List<dynamic>?)
                ?.map((e) => FixedExpense.fromJson(e as Map<String, dynamic>))
                .toList() ??
            const <FixedExpense>[],
      ),
      startingStats: $checkedConvert(
        'starting_stats',
        (v) => StartingStats.fromJson(v as Map<String, dynamic>),
      ),
      startingFlags: $checkedConvert(
        'starting_flags',
        (v) => (v as List<dynamic>?)?.map((e) => e as String).toList() ?? const <String>[],
      ),
      startingRoutines: $checkedConvert(
        'starting_routines',
        (v) =>
            (v as List<dynamic>?)
                ?.map((e) => DailyRoutine.fromJson(e as Map<String, dynamic>))
                .toList() ??
            const <DailyRoutine>[],
      ),
      scheduledEvents: $checkedConvert(
        'scheduled_events',
        (v) =>
            (v as List<dynamic>?)
                ?.map((e) => ScheduledEvent.fromJson(e as Map<String, dynamic>))
                .toList() ??
            const <ScheduledEvent>[],
      ),
      dayPlan: $checkedConvert('day_plan', (v) => DayPlan.fromJson(v as Map<String, dynamic>)),
      exhaustedEventId: $checkedConvert(
        'exhausted_event_id',
        (v) => v == null ? null : EventId.fromJson(v as String),
      ),
      tuningNotes: $checkedConvert('tuning_notes', (v) => v as String?),
    );
    return val;
  },
  fieldKeyMap: const {
    'characterName': 'character_name',
    'characterSummary': 'character_summary',
    'unlockAfterLevelId': 'unlock_after_level_id',
    'daysPerRun': 'days_per_run',
    'salaryRupiah': 'salary_rupiah',
    'salarySourceId': 'salary_source_id',
    'fixedExpenses': 'fixed_expenses',
    'startingStats': 'starting_stats',
    'startingFlags': 'starting_flags',
    'startingRoutines': 'starting_routines',
    'scheduledEvents': 'scheduled_events',
    'dayPlan': 'day_plan',
    'exhaustedEventId': 'exhausted_event_id',
    'tuningNotes': 'tuning_notes',
  },
);

Map<String, dynamic> _$LevelDefinitionToJson(_LevelDefinition instance) => <String, dynamic>{
  'id': instance.id.toJson(),
  'number': instance.number,
  'character_name': instance.characterName,
  'character_summary': instance.characterSummary,
  'portrait': instance.portrait,
  'expressions': instance.expressions?.toJson(),
  'unlock_after_level_id': instance.unlockAfterLevelId?.toJson(),
  'days_per_run': instance.daysPerRun,
  'salary_rupiah': instance.salaryRupiah,
  'salary_source_id': instance.salarySourceId?.toJson(),
  'fixed_expenses': instance.fixedExpenses.map((e) => e.toJson()).toList(),
  'starting_stats': instance.startingStats.toJson(),
  'starting_flags': instance.startingFlags,
  'starting_routines': instance.startingRoutines.map((e) => e.toJson()).toList(),
  'scheduled_events': instance.scheduledEvents.map((e) => e.toJson()).toList(),
  'day_plan': instance.dayPlan.toJson(),
  'exhausted_event_id': instance.exhaustedEventId?.toJson(),
  'tuning_notes': instance.tuningNotes,
};
