import 'package:json_annotation/json_annotation.dart';

@JsonEnum(fieldRename: FieldRename.snake)
enum EventCategory {
  food,
  transport,
  housing,
  family,
  social,
  work,
  health,
  shopping,
  temptation,
  debt,
  gambling,
  investmentScam,
  other,
}
