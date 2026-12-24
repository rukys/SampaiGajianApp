import 'package:freezed_annotation/freezed_annotation.dart';

part 'starting_stats.freezed.dart';
part 'starting_stats.g.dart';

@freezed
abstract class StartingStats with _$StartingStats {
  const factory StartingStats({
    required int moneyRupiah,
    required int energy,
    required int mood,
    required int relationships,
  }) = _StartingStats;

  factory StartingStats.fromJson(Map<String, Object?> json) => _$StartingStatsFromJson(json);
}
