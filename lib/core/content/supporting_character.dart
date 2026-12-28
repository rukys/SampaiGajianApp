import 'package:freezed_annotation/freezed_annotation.dart';

part 'supporting_character.freezed.dart';
part 'supporting_character.g.dart';

@freezed
abstract class SupportingCharacter with _$SupportingCharacter {
  const factory SupportingCharacter({required String id, required String name, String? portrait}) =
      _SupportingCharacter;

  factory SupportingCharacter.fromJson(Map<String, Object?> json) =>
      _$SupportingCharacterFromJson(json);
}
