// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'choice.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Choice _$ChoiceFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_Choice',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const [
        'label',
        'effects',
        'set_flags',
        'clear_flags',
        'follow_up',
        'take_loan',
        'place_bet',
        'invest_in',
        'set_routine',
        'spending_category',
      ],
    );
    final val = _Choice(
      label: $checkedConvert('label', (v) => v as String),
      effects: $checkedConvert(
        'effects',
        (v) => v == null ? const StatEffects() : StatEffects.fromJson(v as Map<String, dynamic>),
      ),
      setFlags: $checkedConvert(
        'set_flags',
        (v) => (v as List<dynamic>?)?.map((e) => e as String).toList() ?? const <String>[],
      ),
      clearFlags: $checkedConvert(
        'clear_flags',
        (v) => (v as List<dynamic>?)?.map((e) => e as String).toList() ?? const <String>[],
      ),
      followUp: $checkedConvert(
        'follow_up',
        (v) => v == null ? null : FollowUp.fromJson(v as Map<String, dynamic>),
      ),
      takeLoan: $checkedConvert(
        'take_loan',
        (v) => v == null ? null : LoanProductId.fromJson(v as String),
      ),
      placeBet: $checkedConvert(
        'place_bet',
        (v) => v == null ? null : GamblingOfferId.fromJson(v as String),
      ),
      investIn: $checkedConvert(
        'invest_in',
        (v) => v == null ? null : InvestmentSchemeId.fromJson(v as String),
      ),
      setRoutine: $checkedConvert(
        'set_routine',
        (v) => v == null ? null : DailyRoutine.fromJson(v as Map<String, dynamic>),
      ),
      spendingCategory: $checkedConvert(
        'spending_category',
        (v) => $enumDecodeNullable(_$EventCategoryEnumMap, v),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'setFlags': 'set_flags',
    'clearFlags': 'clear_flags',
    'followUp': 'follow_up',
    'takeLoan': 'take_loan',
    'placeBet': 'place_bet',
    'investIn': 'invest_in',
    'setRoutine': 'set_routine',
    'spendingCategory': 'spending_category',
  },
);

Map<String, dynamic> _$ChoiceToJson(_Choice instance) => <String, dynamic>{
  'label': instance.label,
  'effects': instance.effects.toJson(),
  'set_flags': instance.setFlags,
  'clear_flags': instance.clearFlags,
  'follow_up': instance.followUp?.toJson(),
  'take_loan': instance.takeLoan?.toJson(),
  'place_bet': instance.placeBet?.toJson(),
  'invest_in': instance.investIn?.toJson(),
  'set_routine': instance.setRoutine?.toJson(),
  'spending_category': _$EventCategoryEnumMap[instance.spendingCategory],
};

const _$EventCategoryEnumMap = {
  EventCategory.food: 'food',
  EventCategory.transport: 'transport',
  EventCategory.housing: 'housing',
  EventCategory.family: 'family',
  EventCategory.social: 'social',
  EventCategory.work: 'work',
  EventCategory.health: 'health',
  EventCategory.shopping: 'shopping',
  EventCategory.temptation: 'temptation',
  EventCategory.debt: 'debt',
  EventCategory.gambling: 'gambling',
  EventCategory.investmentScam: 'investment_scam',
  EventCategory.other: 'other',
};
