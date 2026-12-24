import 'package:json_annotation/json_annotation.dart';

@JsonEnum(fieldRename: FieldRename.snake)
enum EndingType { secure, gettingBy, inDebt, burnout, estrangedFamily }
