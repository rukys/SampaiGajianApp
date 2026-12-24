// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'day_plan.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DayPlan _$DayPlanFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_DayPlan', json, ($checkedConvert) {
      $checkKeys(json, allowedKeys: const ['morning', 'midday', 'events', 'night']);
      final val = _DayPlan(
        morning: $checkedConvert(
          'morning',
          (v) => v == null ? const PhasePlan() : PhasePlan.fromJson(v as Map<String, dynamic>),
        ),
        midday: $checkedConvert(
          'midday',
          (v) => v == null ? const PhasePlan() : PhasePlan.fromJson(v as Map<String, dynamic>),
        ),
        events: $checkedConvert(
          'events',
          (v) => v == null ? const PhasePlan() : PhasePlan.fromJson(v as Map<String, dynamic>),
        ),
        night: $checkedConvert(
          'night',
          (v) => v == null ? const PhasePlan() : PhasePlan.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    });

Map<String, dynamic> _$DayPlanToJson(_DayPlan instance) => <String, dynamic>{
  'morning': instance.morning.toJson(),
  'midday': instance.midday.toJson(),
  'events': instance.events.toJson(),
  'night': instance.night.toJson(),
};
