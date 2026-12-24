// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fixed_expense.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FixedExpense _$FixedExpenseFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_FixedExpense', json, ($checkedConvert) {
      $checkKeys(
        json,
        allowedKeys: const ['id', 'label', 'category', 'amount_rupiah', 'amount_source_id'],
      );
      final val = _FixedExpense(
        id: $checkedConvert('id', (v) => v as String),
        label: $checkedConvert('label', (v) => v as String),
        category: $checkedConvert('category', (v) => $enumDecode(_$EventCategoryEnumMap, v)),
        amountRupiah: $checkedConvert('amount_rupiah', (v) => (v as num?)?.toInt()),
        amountSourceId: $checkedConvert(
          'amount_source_id',
          (v) => v == null ? null : SourceId.fromJson(v as String),
        ),
      );
      return val;
    }, fieldKeyMap: const {'amountRupiah': 'amount_rupiah', 'amountSourceId': 'amount_source_id'});

Map<String, dynamic> _$FixedExpenseToJson(_FixedExpense instance) => <String, dynamic>{
  'id': instance.id,
  'label': instance.label,
  'category': _$EventCategoryEnumMap[instance.category]!,
  'amount_rupiah': instance.amountRupiah,
  'amount_source_id': instance.amountSourceId?.toJson(),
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
