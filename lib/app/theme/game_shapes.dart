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
    required this.radiusPhone,
    required this.phoneBezel,
    required this.depthSmall,
    required this.focusRingWidth,
    required this.focusRingGap,
    required this.dividerThickness,
    required this.dashLength,
    required this.dashGap,
    required this.shineThickness,
    required this.shineInset,
    required this.barEndLine,
    required this.textStroke,
  });

  static const standard = GameShapes(
    outlineThick: 3,
    outlineThin: 2,
    radiusSmall: 8,
    radiusMedium: 16,
    radiusLarge: 20,
    depth: 4,
    depthPressed: 1,
    radiusPhone: 28,
    phoneBezel: 6,
    depthSmall: 3,
    focusRingWidth: 3,
    focusRingGap: 3,
    dividerThickness: 1,
    dashLength: 6,
    dashGap: 4,
    shineThickness: 3,
    shineInset: 6,
    barEndLine: 2,
    textStroke: 4,
  );

  final double outlineThick;
  final double outlineThin;
  final double radiusSmall;
  final double radiusMedium;
  final double radiusLarge;
  final double depth;
  final double depthPressed;
  final double radiusPhone;
  final double phoneBezel;
  final double depthSmall;
  final double focusRingWidth;
  final double focusRingGap;
  final double dividerThickness;
  final double dashLength;
  final double dashGap;
  final double shineThickness;
  final double shineInset;
  final double barEndLine;
  final double textStroke;

  @override
  GameShapes copyWith({
    double? outlineThick,
    double? outlineThin,
    double? radiusSmall,
    double? radiusMedium,
    double? radiusLarge,
    double? depth,
    double? depthPressed,
    double? radiusPhone,
    double? phoneBezel,
    double? depthSmall,
    double? focusRingWidth,
    double? focusRingGap,
    double? dividerThickness,
    double? dashLength,
    double? dashGap,
    double? shineThickness,
    double? shineInset,
    double? barEndLine,
    double? textStroke,
  }) {
    return GameShapes(
      outlineThick: outlineThick ?? this.outlineThick,
      outlineThin: outlineThin ?? this.outlineThin,
      radiusSmall: radiusSmall ?? this.radiusSmall,
      radiusMedium: radiusMedium ?? this.radiusMedium,
      radiusLarge: radiusLarge ?? this.radiusLarge,
      depth: depth ?? this.depth,
      depthPressed: depthPressed ?? this.depthPressed,
      radiusPhone: radiusPhone ?? this.radiusPhone,
      phoneBezel: phoneBezel ?? this.phoneBezel,
      depthSmall: depthSmall ?? this.depthSmall,
      focusRingWidth: focusRingWidth ?? this.focusRingWidth,
      focusRingGap: focusRingGap ?? this.focusRingGap,
      dividerThickness: dividerThickness ?? this.dividerThickness,
      dashLength: dashLength ?? this.dashLength,
      dashGap: dashGap ?? this.dashGap,
      shineThickness: shineThickness ?? this.shineThickness,
      shineInset: shineInset ?? this.shineInset,
      barEndLine: barEndLine ?? this.barEndLine,
      textStroke: textStroke ?? this.textStroke,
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
