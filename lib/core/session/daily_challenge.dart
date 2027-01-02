import 'package:freezed_annotation/freezed_annotation.dart';

import '../content/content_ids.dart';
import '../content/level_definition.dart';
import '../rng/run_rng.dart';

part 'daily_challenge.freezed.dart';
part 'daily_challenge.g.dart';

@freezed
abstract class ChallengeDate with _$ChallengeDate {
  const ChallengeDate._();

  const factory ChallengeDate({required int year, required int month, required int day}) =
      _ChallengeDate;

  factory ChallengeDate.fromJson(Map<String, Object?> json) => _$ChallengeDateFromJson(json);

  factory ChallengeDate.fromClock(DateTime time) =>
      ChallengeDate(year: time.year, month: time.month, day: time.day);

  DateTime get asDateTime => DateTime(year, month, day);

  int seedFor(LevelDefinition level) =>
      dailyChallengeSeed(year: year, month: month, day: day, levelNumber: level.number);
}

@freezed
abstract class DailyChallengeResult with _$DailyChallengeResult {
  const DailyChallengeResult._();

  const factory DailyChallengeResult({
    required ChallengeDate date,
    required String levelId,
    required int stars,
    required int finalMoneyRupiah,
    required int outstandingDebtRupiah,
  }) = _DailyChallengeResult;

  factory DailyChallengeResult.fromJson(Map<String, Object?> json) =>
      _$DailyChallengeResultFromJson(json);

  int get netWorthRupiah => finalMoneyRupiah - outstandingDebtRupiah;

  bool isFor(ChallengeDate otherDate, LevelId otherLevelId) =>
      date == otherDate && levelId == otherLevelId.value;

  bool isBetterThan(DailyChallengeResult other) {
    return stars == other.stars ? netWorthRupiah > other.netWorthRupiah : stars > other.stars;
  }
}
