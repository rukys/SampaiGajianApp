import 'package:json_annotation/json_annotation.dart';

@JsonEnum(fieldRename: FieldRename.snake)
enum DayPhase {
  morning,
  midday,
  events,
  night;

  DayPhase? get nextOrNull {
    return switch (this) {
      DayPhase.morning => DayPhase.midday,
      DayPhase.midday => DayPhase.events,
      DayPhase.events => DayPhase.night,
      DayPhase.night => null,
    };
  }
}
