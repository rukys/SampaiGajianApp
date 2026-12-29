import 'package:freezed_annotation/freezed_annotation.dart';

part 'character_expressions.freezed.dart';
part 'character_expressions.g.dart';

@freezed
abstract class CharacterExpressions with _$CharacterExpressions {
  const factory CharacterExpressions({
    required String happy,
    required String stressed,
    required String sick,
  }) = _CharacterExpressions;

  factory CharacterExpressions.fromJson(Map<String, Object?> json) =>
      _$CharacterExpressionsFromJson(json);
}
