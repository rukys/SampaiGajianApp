import 'package:material_ui/material_ui.dart';

import 'game_colors.dart';
import 'game_shapes.dart';
import 'game_spacing.dart';
import 'game_typography.dart';

ThemeData buildAppTheme() {
  const colors = GameColors.standard;
  final typography = GameTypography.withInk(colors.ink);
  final colorScheme = ColorScheme(
    brightness: Brightness.light,
    primary: colors.primary,
    onPrimary: colors.ink,
    secondary: colors.accent,
    onSecondary: colors.ink,
    error: colors.danger,
    onError: colors.card,
    surface: colors.card,
    onSurface: colors.ink,
    outline: colors.ink,
  );
  return ThemeData(
    useMaterial3: true,
    colorScheme: colorScheme,
    scaffoldBackgroundColor: colors.sceneDay,
    fontFamily: GameFontFamilies.body,
    textTheme: typography.toTextTheme(),
    focusColor: colors.info,
    extensions: [colors, typography, GameShapes.standard, GameSpacing.standard],
  );
}
