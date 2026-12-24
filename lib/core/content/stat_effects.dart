import 'package:freezed_annotation/freezed_annotation.dart';

part 'stat_effects.freezed.dart';
part 'stat_effects.g.dart';

@freezed
abstract class StatEffects with _$StatEffects {
  const factory StatEffects({
    @JsonKey(name: 'money') @Default(0) int moneyRupiah,
    @Default(0) int energy,
    @Default(0) int mood,
    @Default(0) int relationships,
    @Default(0) int gamblingAddiction,
  }) = _StatEffects;

  factory StatEffects.fromJson(Map<String, Object?> json) => _$StatEffectsFromJson(json);
}
