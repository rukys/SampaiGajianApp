import 'package:freezed_annotation/freezed_annotation.dart';

import 'content_ids.dart';

part 'reference_source.freezed.dart';
part 'reference_source.g.dart';

@freezed
abstract class ReferenceSource with _$ReferenceSource {
  const factory ReferenceSource({
    required SourceId id,
    required String title,
    required String publisher,
    required int year,
    String? note,
    @Default(false) bool isFiction,
  }) = _ReferenceSource;

  factory ReferenceSource.fromJson(Map<String, Object?> json) => _$ReferenceSourceFromJson(json);
}
