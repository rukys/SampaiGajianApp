// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gambling_rules.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GamblingRules _$GamblingRulesFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_GamblingRules', json, ($checkedConvert) {
      $checkKeys(json, allowedKeys: const ['addiction_points_per_extra_weight', 'offers']);
      final val = _GamblingRules(
        addictionPointsPerExtraWeight: $checkedConvert(
          'addiction_points_per_extra_weight',
          (v) => (v as num?)?.toInt(),
        ),
        offers: $checkedConvert(
          'offers',
          (v) =>
              (v as List<dynamic>?)
                  ?.map((e) => GamblingOffer.fromJson(e as Map<String, dynamic>))
                  .toList() ??
              const <GamblingOffer>[],
        ),
      );
      return val;
    }, fieldKeyMap: const {'addictionPointsPerExtraWeight': 'addiction_points_per_extra_weight'});

Map<String, dynamic> _$GamblingRulesToJson(_GamblingRules instance) => <String, dynamic>{
  'addiction_points_per_extra_weight': instance.addictionPointsPerExtraWeight,
  'offers': instance.offers.map((e) => e.toJson()).toList(),
};
