// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'character_expressions.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CharacterExpressions _$CharacterExpressionsFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_CharacterExpressions', json, ($checkedConvert) {
      $checkKeys(json, allowedKeys: const ['happy', 'stressed', 'sick']);
      final val = _CharacterExpressions(
        happy: $checkedConvert('happy', (v) => v as String),
        stressed: $checkedConvert('stressed', (v) => v as String),
        sick: $checkedConvert('sick', (v) => v as String),
      );
      return val;
    });

Map<String, dynamic> _$CharacterExpressionsToJson(_CharacterExpressions instance) =>
    <String, dynamic>{
      'happy': instance.happy,
      'stressed': instance.stressed,
      'sick': instance.sick,
    };
