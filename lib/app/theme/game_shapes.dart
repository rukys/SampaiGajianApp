import 'package:material_ui/material_ui.dart';

@immutable
class GameShapes extends ThemeExtension<GameShapes> {
  const GameShapes({
    required this.outlineThick,
    required this.outlineThin,
    required this.radiusSmall,
    required this.radiusMedium,
    required this.radiusLarge,
    required this.depth,
    required this.depthPressed,
  });

  static const standard = GameShapes(
    outlineThick: 3,
    outlineThin: 2,
    radiusSmall: 8,
    radiusMedium: 16,
    radiusLarge: 20,
    depth: 4,
    depthPressed: 1,
  );

  final double outlineThick;
  final double outlineThin;
  final double radiusSmall;
  final double radiusMedium;
  final double radiusLarge;
  final double depth;
  final double depthPressed;

  @override
  GameShapes copyWith({
    double? outlineThick,
    double? outlineThin,
    double? radiusSmall,
    double? radiusMedium,
    double? radiusLarge,
    double? depth,
    double? depthPressed,
  }) {
    return GameShapes(
      outlineThick: outlineThick ?? this.outlineThick,
      outlineThin: outlineThin ?? this.outlineThin,
      radiusSmall: radiusSmall ?? this.radiusSmall,
      radiusMedium: radiusMedium ?? this.radiusMedium,
      radiusLarge: radiusLarge ?? this.radiusLarge,
      depth: depth ?? this.depth,
      depthPressed: depthPressed ?? this.depthPressed,
    );
  }

  @override
  GameShapes lerp(GameShapes? other, double t) {
    const halfway = 0.5;
    if (other == null || t < halfway) {
      return this;
    }
    return other;
  }
}
