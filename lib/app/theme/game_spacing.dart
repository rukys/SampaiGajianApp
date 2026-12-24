import 'package:material_ui/material_ui.dart';

@immutable
class GameSpacing extends ThemeExtension<GameSpacing> {
  const GameSpacing({
    required this.extraSmall,
    required this.small,
    required this.mediumSmall,
    required this.medium,
    required this.large,
    required this.extraLarge,
    required this.huge,
    required this.screenEdgePhone,
    required this.screenEdgeWide,
    required this.maxContentWidth,
  });

  static const standard = GameSpacing(
    extraSmall: 4,
    small: 8,
    mediumSmall: 12,
    medium: 16,
    large: 24,
    extraLarge: 32,
    huge: 48,
    screenEdgePhone: 16,
    screenEdgeWide: 24,
    maxContentWidth: 480,
  );

  final double extraSmall;
  final double small;
  final double mediumSmall;
  final double medium;
  final double large;
  final double extraLarge;
  final double huge;
  final double screenEdgePhone;
  final double screenEdgeWide;
  final double maxContentWidth;

  double get cardPadding => medium;
  double get gapBetweenCards => medium;

  @override
  GameSpacing copyWith({
    double? extraSmall,
    double? small,
    double? mediumSmall,
    double? medium,
    double? large,
    double? extraLarge,
    double? huge,
    double? screenEdgePhone,
    double? screenEdgeWide,
    double? maxContentWidth,
  }) {
    return GameSpacing(
      extraSmall: extraSmall ?? this.extraSmall,
      small: small ?? this.small,
      mediumSmall: mediumSmall ?? this.mediumSmall,
      medium: medium ?? this.medium,
      large: large ?? this.large,
      extraLarge: extraLarge ?? this.extraLarge,
      huge: huge ?? this.huge,
      screenEdgePhone: screenEdgePhone ?? this.screenEdgePhone,
      screenEdgeWide: screenEdgeWide ?? this.screenEdgeWide,
      maxContentWidth: maxContentWidth ?? this.maxContentWidth,
    );
  }

  @override
  GameSpacing lerp(GameSpacing? other, double t) {
    const halfway = 0.5;
    if (other == null || t < halfway) {
      return this;
    }
    return other;
  }
}
