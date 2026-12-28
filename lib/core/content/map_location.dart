import 'package:freezed_annotation/freezed_annotation.dart';

part 'map_location.freezed.dart';
part 'map_location.g.dart';

@freezed
abstract class MapLocation with _$MapLocation {
  const factory MapLocation({required int levelNumber, required String name}) = _MapLocation;

  factory MapLocation.fromJson(Map<String, Object?> json) => _$MapLocationFromJson(json);
}
