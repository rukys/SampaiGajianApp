import 'package:freezed_annotation/freezed_annotation.dart';

part 'game_settings.freezed.dart';
part 'game_settings.g.dart';

@JsonEnum(fieldRename: FieldRename.snake)
enum TextSizeOption {
  small(scaleFactor: 0.9),
  normal(scaleFactor: 1),
  large(scaleFactor: 1.2);

  const TextSizeOption({required this.scaleFactor});

  final double scaleFactor;
}

@freezed
abstract class GameSettings with _$GameSettings {
  const factory GameSettings({
    @Default(TextSizeOption.normal) TextSizeOption textSize,
    @Default(true) bool isSoundOn,
    @Default(true) bool isVibrationOn,
    @Default(true) bool isCityMoving,
    @Default(false) bool unlockAllLevels,
  }) = _GameSettings;

  factory GameSettings.fromJson(Map<String, Object?> json) => _$GameSettingsFromJson(json);
}
