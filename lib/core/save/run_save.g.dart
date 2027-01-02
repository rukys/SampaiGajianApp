// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'run_save.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RunSave _$RunSaveFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_RunSave',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const [
        'schema_version',
        'content_fingerprint',
        'seed',
        'state',
        'log_entries',
        'challenge_date',
      ],
    );
    final val = _RunSave(
      schemaVersion: $checkedConvert('schema_version', (v) => (v as num).toInt()),
      contentFingerprint: $checkedConvert('content_fingerprint', (v) => (v as num).toInt()),
      seed: $checkedConvert('seed', (v) => (v as num).toInt()),
      state: $checkedConvert('state', (v) => GameState.fromJson(v as Map<String, dynamic>)),
      logEntries: $checkedConvert(
        'log_entries',
        (v) => (v as List<dynamic>)
            .map((e) => RunLogEntry.fromJson(e as Map<String, dynamic>))
            .toList(),
      ),
      challengeDate: $checkedConvert(
        'challenge_date',
        (v) => v == null ? null : ChallengeDate.fromJson(v as Map<String, dynamic>),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'schemaVersion': 'schema_version',
    'contentFingerprint': 'content_fingerprint',
    'logEntries': 'log_entries',
    'challengeDate': 'challenge_date',
  },
);

Map<String, dynamic> _$RunSaveToJson(_RunSave instance) => <String, dynamic>{
  'schema_version': instance.schemaVersion,
  'content_fingerprint': instance.contentFingerprint,
  'seed': instance.seed,
  'state': instance.state.toJson(),
  'log_entries': instance.logEntries.map((e) => e.toJson()).toList(),
  'challenge_date': instance.challengeDate?.toJson(),
};
