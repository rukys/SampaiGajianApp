import 'package:freezed_annotation/freezed_annotation.dart';

import 'city_price.dart';
import 'map_location.dart';
import 'supporting_character.dart';

part 'city.freezed.dart';
part 'city.g.dart';

@freezed
abstract class City with _$City {
  const City._();

  const factory City({
    required String id,
    required String name,
    @Default(<CityPrice>[]) List<CityPrice> prices,
    @Default(<MapLocation>[]) List<MapLocation> locations,
    @Default(<SupportingCharacter>[]) List<SupportingCharacter> characters,
  }) = _City;

  factory City.fromJson(Map<String, Object?> json) => _$CityFromJson(json);

  SupportingCharacter? characterOrNull(String id) {
    for (final character in characters) {
      if (character.id == id) {
        return character;
      }
    }
    return null;
  }

  String? locationNameFor(int levelNumber) {
    for (final location in locations) {
      if (location.levelNumber == levelNumber) {
        return location.name;
      }
    }
    return null;
  }
}
