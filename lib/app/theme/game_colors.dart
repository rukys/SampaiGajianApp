import 'package:material_ui/material_ui.dart';

import 'game_scene.dart';

@immutable
class GameColors extends ThemeExtension<GameColors> {
  const GameColors({
    required this.ink,
    required this.card,
    required this.sheet,
    required this.sand,
    required this.mutedText,
    required this.primary,
    required this.primaryDepth,
    required this.accent,
    required this.accentDepth,
    required this.good,
    required this.goodText,
    required this.danger,
    required this.info,
    required this.starEmpty,
    required this.disabled,
    required this.adGrey,
    required this.sceneDay,
    required this.sceneDayPattern,
    required this.sceneNight,
    required this.sceneNightCard,
    required this.sceneEnding,
    required this.sceneEndingRay,
    required this.energyBarFill,
    required this.moodBarFill,
    required this.relationshipsBarFill,
    required this.shine,
    required this.dimmer,
  });

  static const standard = GameColors(
    ink: Color(0xFF24150A),
    card: Color(0xFFFFFBEF),
    sheet: Color(0xFFFFF6CC),
    sand: Color(0xFFFDD995),
    mutedText: Color(0xFF7A5A2E),
    primary: Color(0xFFFFBD2F),
    primaryDepth: Color(0xFFD19000),
    accent: Color(0xFFEC6830),
    accentDepth: Color(0xFFBA481F),
    good: Color(0xFF8DC666),
    goodText: Color(0xFF3E6B1F),
    danger: Color(0xFFB3261E),
    info: Color(0xFF046B78),
    starEmpty: Color(0xFFFFE6BA),
    disabled: Color(0xFFD9CFB8),
    adGrey: Color(0xFFC9C4B8),
    sceneDay: Color(0xFF75CDCC),
    sceneDayPattern: Color(0xFF70C8C8),
    sceneNight: Color(0xFF051427),
    sceneNightCard: Color(0xFF1D2F46),
    sceneEnding: Color(0xFF046B78),
    sceneEndingRay: Color(0xFF09828F),
    energyBarFill: Color(0xFF8DC666),
    moodBarFill: Color(0xFF2BA7B0),
    relationshipsBarFill: Color(0xFFEC6830),
    shine: Color(0x59FFFFFF),
    dimmer: Color(0x9924150A),
  );

  final Color ink;
  final Color card;
  final Color sheet;
  final Color sand;
  final Color mutedText;
  final Color primary;
  final Color primaryDepth;
  final Color accent;
  final Color accentDepth;
  final Color good;
  final Color goodText;
  final Color danger;
  final Color info;
  final Color starEmpty;
  final Color disabled;
  final Color adGrey;
  final Color sceneDay;
  final Color sceneDayPattern;
  final Color sceneNight;
  final Color sceneNightCard;
  final Color sceneEnding;
  final Color sceneEndingRay;
  final Color energyBarFill;
  final Color moodBarFill;
  final Color relationshipsBarFill;
  final Color shine;
  final Color dimmer;

  Color backgroundFor(GameScene scene) {
    return switch (scene) {
      GameScene.day => sceneDay,
      GameScene.night => sceneNight,
      GameScene.ending => sceneEnding,
      GameScene.endingPlain => sceneEnding,
    };
  }

  @override
  GameColors copyWith({
    Color? ink,
    Color? card,
    Color? sheet,
    Color? sand,
    Color? mutedText,
    Color? primary,
    Color? primaryDepth,
    Color? accent,
    Color? accentDepth,
    Color? good,
    Color? goodText,
    Color? danger,
    Color? info,
    Color? starEmpty,
    Color? disabled,
    Color? adGrey,
    Color? sceneDay,
    Color? sceneDayPattern,
    Color? sceneNight,
    Color? sceneNightCard,
    Color? sceneEnding,
    Color? sceneEndingRay,
    Color? energyBarFill,
    Color? moodBarFill,
    Color? relationshipsBarFill,
    Color? shine,
    Color? dimmer,
  }) {
    return GameColors(
      ink: ink ?? this.ink,
      card: card ?? this.card,
      sheet: sheet ?? this.sheet,
      sand: sand ?? this.sand,
      mutedText: mutedText ?? this.mutedText,
      primary: primary ?? this.primary,
      primaryDepth: primaryDepth ?? this.primaryDepth,
      accent: accent ?? this.accent,
      accentDepth: accentDepth ?? this.accentDepth,
      good: good ?? this.good,
      goodText: goodText ?? this.goodText,
      danger: danger ?? this.danger,
      info: info ?? this.info,
      starEmpty: starEmpty ?? this.starEmpty,
      disabled: disabled ?? this.disabled,
      adGrey: adGrey ?? this.adGrey,
      sceneDay: sceneDay ?? this.sceneDay,
      sceneDayPattern: sceneDayPattern ?? this.sceneDayPattern,
      sceneNight: sceneNight ?? this.sceneNight,
      sceneNightCard: sceneNightCard ?? this.sceneNightCard,
      sceneEnding: sceneEnding ?? this.sceneEnding,
      sceneEndingRay: sceneEndingRay ?? this.sceneEndingRay,
      energyBarFill: energyBarFill ?? this.energyBarFill,
      moodBarFill: moodBarFill ?? this.moodBarFill,
      relationshipsBarFill: relationshipsBarFill ?? this.relationshipsBarFill,
      shine: shine ?? this.shine,
      dimmer: dimmer ?? this.dimmer,
    );
  }

  @override
  GameColors lerp(GameColors? other, double t) {
    const halfway = 0.5;
    if (other == null || t < halfway) {
      return this;
    }
    return other;
  }
}
