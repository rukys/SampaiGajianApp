import 'package:freezed_annotation/freezed_annotation.dart';

import 'ending_type.dart';

part 'ending_definition.freezed.dart';
part 'ending_definition.g.dart';

const maxEndingStars = 3;

@freezed
abstract class EndingDefinition with _$EndingDefinition {
  const factory EndingDefinition({
    required EndingType type,
    required int stars,
    required String title,
    required String text,
    required String closingLine,
    required String hint,
    String? illustration,
  }) = _EndingDefinition;

  factory EndingDefinition.fromJson(Map<String, Object?> json) => _$EndingDefinitionFromJson(json);
}
