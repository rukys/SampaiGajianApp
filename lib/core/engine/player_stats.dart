import 'package:freezed_annotation/freezed_annotation.dart';

part 'player_stats.freezed.dart';
part 'player_stats.g.dart';

const minStatValue = 0;
const maxStatValue = 100;

@freezed
abstract class PlayerStats with _$PlayerStats {
  const factory PlayerStats({
    required int moneyRupiah,
    required int energy,
    required int mood,
    required int relationships,
    @Default(0) int gamblingAddiction,
    int? creditScore,
  }) = _PlayerStats;

  factory PlayerStats.fromJson(Map<String, Object?> json) => _$PlayerStatsFromJson(json);
}

int clampStat(int value) => value.clamp(minStatValue, maxStatValue);
