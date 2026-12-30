// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'player_action.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ChoiceSelected _$ChoiceSelectedFromJson(Map<String, dynamic> json) =>
    $checkedCreate('ChoiceSelected', json, ($checkedConvert) {
      $checkKeys(json, allowedKeys: const ['choice_index', 'type']);
      final val = ChoiceSelected(
        choiceIndex: $checkedConvert('choice_index', (v) => (v as num).toInt()),
        $type: $checkedConvert('type', (v) => v as String?),
      );
      return val;
    }, fieldKeyMap: const {'choiceIndex': 'choice_index', r'$type': 'type'});

Map<String, dynamic> _$ChoiceSelectedToJson(ChoiceSelected instance) => <String, dynamic>{
  'choice_index': instance.choiceIndex,
  'type': instance.$type,
};

DailyActionSelected _$DailyActionSelectedFromJson(Map<String, dynamic> json) =>
    $checkedCreate('DailyActionSelected', json, ($checkedConvert) {
      $checkKeys(json, allowedKeys: const ['action_id', 'type']);
      final val = DailyActionSelected(
        actionId: $checkedConvert('action_id', (v) => DailyActionId.fromJson(v as String)),
        $type: $checkedConvert('type', (v) => v as String?),
      );
      return val;
    }, fieldKeyMap: const {'actionId': 'action_id', r'$type': 'type'});

Map<String, dynamic> _$DailyActionSelectedToJson(DailyActionSelected instance) => <String, dynamic>{
  'action_id': instance.actionId.toJson(),
  'type': instance.$type,
};

GoalSavingsWithdrawalRequested _$GoalSavingsWithdrawalRequestedFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('GoalSavingsWithdrawalRequested', json, ($checkedConvert) {
  $checkKeys(json, allowedKeys: const ['type']);
  final val = GoalSavingsWithdrawalRequested($type: $checkedConvert('type', (v) => v as String?));
  return val;
}, fieldKeyMap: const {r'$type': 'type'});

Map<String, dynamic> _$GoalSavingsWithdrawalRequestedToJson(
  GoalSavingsWithdrawalRequested instance,
) => <String, dynamic>{'type': instance.$type};

PhaseEnded _$PhaseEndedFromJson(Map<String, dynamic> json) =>
    $checkedCreate('PhaseEnded', json, ($checkedConvert) {
      $checkKeys(json, allowedKeys: const ['type']);
      final val = PhaseEnded($type: $checkedConvert('type', (v) => v as String?));
      return val;
    }, fieldKeyMap: const {r'$type': 'type'});

Map<String, dynamic> _$PhaseEndedToJson(PhaseEnded instance) => <String, dynamic>{
  'type': instance.$type,
};

DayEnded _$DayEndedFromJson(Map<String, dynamic> json) =>
    $checkedCreate('DayEnded', json, ($checkedConvert) {
      $checkKeys(json, allowedKeys: const ['type']);
      final val = DayEnded($type: $checkedConvert('type', (v) => v as String?));
      return val;
    }, fieldKeyMap: const {r'$type': 'type'});

Map<String, dynamic> _$DayEndedToJson(DayEnded instance) => <String, dynamic>{
  'type': instance.$type,
};
