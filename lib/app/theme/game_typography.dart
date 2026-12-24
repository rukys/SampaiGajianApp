import 'package:material_ui/material_ui.dart';

abstract final class GameFontFamilies {
  static const display = 'LilitaOne';
  static const body = 'Nunito';
}

@immutable
class GameTypography extends ThemeExtension<GameTypography> {
  const GameTypography({
    required this.displayLarge,
    required this.displayMedium,
    required this.titleLarge,
    required this.buttonLabel,
    required this.titleMedium,
    required this.bodyLarge,
    required this.bodyMedium,
    required this.labelMedium,
    required this.caption,
  });

  factory GameTypography.withInk(Color ink) {
    return GameTypography(
      displayLarge: _displayStyle(ink: ink, fontSize: 36, height: 1.1),
      displayMedium: _displayStyle(ink: ink, fontSize: 28, height: 1.15),
      titleLarge: _displayStyle(ink: ink, fontSize: 22, height: 1.2),
      buttonLabel: _displayStyle(ink: ink, fontSize: 20, height: 1.2),
      titleMedium: _bodyStyle(ink: ink, fontSize: 18, height: 1.3, weight: FontWeight.w800),
      bodyLarge: _bodyStyle(ink: ink, fontSize: 17, height: 1.45, weight: FontWeight.w700),
      bodyMedium: _bodyStyle(ink: ink, fontSize: 15, height: 1.45, weight: FontWeight.w600),
      labelMedium: _bodyStyle(ink: ink, fontSize: 14, height: 1.3, weight: FontWeight.w800),
      caption: _bodyStyle(ink: ink, fontSize: 13, height: 1.35, weight: FontWeight.w700),
    );
  }

  final TextStyle displayLarge;
  final TextStyle displayMedium;
  final TextStyle titleLarge;
  final TextStyle buttonLabel;
  final TextStyle titleMedium;
  final TextStyle bodyLarge;
  final TextStyle bodyMedium;
  final TextStyle labelMedium;
  final TextStyle caption;

  TextTheme toTextTheme() {
    return TextTheme(
      displayLarge: displayLarge,
      displayMedium: displayMedium,
      titleLarge: titleLarge,
      titleMedium: titleMedium,
      bodyLarge: bodyLarge,
      bodyMedium: bodyMedium,
      bodySmall: caption,
      labelLarge: buttonLabel,
      labelMedium: labelMedium,
      labelSmall: caption,
    );
  }

  static TextStyle _displayStyle({
    required Color ink,
    required double fontSize,
    required double height,
  }) {
    return TextStyle(
      fontFamily: GameFontFamilies.display,
      fontSize: fontSize,
      height: height,
      color: ink,
    );
  }

  static TextStyle _bodyStyle({
    required Color ink,
    required double fontSize,
    required double height,
    required FontWeight weight,
  }) {
    return TextStyle(
      fontFamily: GameFontFamilies.body,
      fontSize: fontSize,
      height: height,
      fontWeight: weight,
      fontVariations: [FontVariation.weight(weight.value.toDouble())],
      color: ink,
    );
  }

  @override
  GameTypography copyWith({
    TextStyle? displayLarge,
    TextStyle? displayMedium,
    TextStyle? titleLarge,
    TextStyle? buttonLabel,
    TextStyle? titleMedium,
    TextStyle? bodyLarge,
    TextStyle? bodyMedium,
    TextStyle? labelMedium,
    TextStyle? caption,
  }) {
    return GameTypography(
      displayLarge: displayLarge ?? this.displayLarge,
      displayMedium: displayMedium ?? this.displayMedium,
      titleLarge: titleLarge ?? this.titleLarge,
      buttonLabel: buttonLabel ?? this.buttonLabel,
      titleMedium: titleMedium ?? this.titleMedium,
      bodyLarge: bodyLarge ?? this.bodyLarge,
      bodyMedium: bodyMedium ?? this.bodyMedium,
      labelMedium: labelMedium ?? this.labelMedium,
      caption: caption ?? this.caption,
    );
  }

  @override
  GameTypography lerp(GameTypography? other, double t) {
    const halfway = 0.5;
    if (other == null || t < halfway) {
      return this;
    }
    return other;
  }
}
