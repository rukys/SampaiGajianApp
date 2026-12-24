import 'package:json_annotation/json_annotation.dart';

@JsonEnum(fieldRename: FieldRename.snake)
enum TemptationType { legalOnlineLoan, illegalOnlineLoan, payLater, onlineGambling, investmentScam }
