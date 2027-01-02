// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'player_progress.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PlayerProgress _$PlayerProgressFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_PlayerProgress',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const [
        'best_stars_by_level_id',
        'finished_level_ids',
        'seen_endings',
        'reached_goal_level_ids',
        'last_played_level_id',
        'has_seen_guide',
        'seen_unlock_level_ids',
        'character_names_by_level_id',
        'daily_challenge_results',
      ],
    );
    final val = _PlayerProgress(
      bestStarsByLevelId: $checkedConvert(
        'best_stars_by_level_id',
        (v) =>
            (v as Map<String, dynamic>?)?.map((k, e) => MapEntry(k, (e as num).toInt())) ??
            const <String, int>{},
      ),
      finishedLevelIds: $checkedConvert(
        'finished_level_ids',
        (v) => (v as List<dynamic>?)?.map((e) => e as String).toList() ?? const <String>[],
      ),
      seenEndings: $checkedConvert(
        'seen_endings',
        (v) =>
            (v as List<dynamic>?)?.map((e) => $enumDecode(_$EndingTypeEnumMap, e)).toList() ??
            const <EndingType>[],
      ),
      reachedGoalLevelIds: $checkedConvert(
        'reached_goal_level_ids',
        (v) => (v as List<dynamic>?)?.map((e) => e as String).toList() ?? const <String>[],
      ),
      lastPlayedLevelId: $checkedConvert('last_played_level_id', (v) => v as String?),
      hasSeenGuide: $checkedConvert('has_seen_guide', (v) => v as bool? ?? false),
      seenUnlockLevelIds: $checkedConvert(
        'seen_unlock_level_ids',
        (v) => (v as List<dynamic>?)?.map((e) => e as String).toList() ?? const <String>[],
      ),
      characterNamesByLevelId: $checkedConvert(
        'character_names_by_level_id',
        (v) =>
            (v as Map<String, dynamic>?)?.map((k, e) => MapEntry(k, e as String)) ??
            const <String, String>{},
      ),
      dailyChallengeResults: $checkedConvert(
        'daily_challenge_results',
        (v) =>
            (v as List<dynamic>?)
                ?.map((e) => DailyChallengeResult.fromJson(e as Map<String, dynamic>))
                .toList() ??
            const <DailyChallengeResult>[],
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'bestStarsByLevelId': 'best_stars_by_level_id',
    'finishedLevelIds': 'finished_level_ids',
    'seenEndings': 'seen_endings',
    'reachedGoalLevelIds': 'reached_goal_level_ids',
    'lastPlayedLevelId': 'last_played_level_id',
    'hasSeenGuide': 'has_seen_guide',
    'seenUnlockLevelIds': 'seen_unlock_level_ids',
    'characterNamesByLevelId': 'character_names_by_level_id',
    'dailyChallengeResults': 'daily_challenge_results',
  },
);

Map<String, dynamic> _$PlayerProgressToJson(_PlayerProgress instance) => <String, dynamic>{
  'best_stars_by_level_id': instance.bestStarsByLevelId,
  'finished_level_ids': instance.finishedLevelIds,
  'seen_endings': instance.seenEndings.map((e) => _$EndingTypeEnumMap[e]!).toList(),
  'reached_goal_level_ids': instance.reachedGoalLevelIds,
  'last_played_level_id': instance.lastPlayedLevelId,
  'has_seen_guide': instance.hasSeenGuide,
  'seen_unlock_level_ids': instance.seenUnlockLevelIds,
  'character_names_by_level_id': instance.characterNamesByLevelId,
  'daily_challenge_results': instance.dailyChallengeResults.map((e) => e.toJson()).toList(),
};

const _$EndingTypeEnumMap = {
  EndingType.secure: 'secure',
  EndingType.gettingBy: 'getting_by',
  EndingType.inDebt: 'in_debt',
  EndingType.burnout: 'burnout',
  EndingType.estrangedFamily: 'estranged_family',
};
