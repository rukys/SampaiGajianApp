import 'package:material_ui/material_ui.dart';

import 'game_colors.dart';
import 'game_shapes.dart';
import 'game_sizes.dart';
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
  const shapes = GameShapes.standard;
  OutlineInputBorder fieldBorder(Color color, double width) => OutlineInputBorder(
    borderRadius: BorderRadius.circular(shapes.radiusMedium),
    borderSide: BorderSide(color: color, width: width),
  );
  return ThemeData(
    useMaterial3: true,
    colorScheme: colorScheme,
    scaffoldBackgroundColor: colors.sceneDay,
    fontFamily: GameFontFamilies.body,
    textTheme: typography.toTextTheme(),
    focusColor: colors.info,
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: colors.sheet,
      modalBackgroundColor: colors.sheet,
      modalBarrierColor: colors.dimmer,
      dragHandleColor: colors.mutedText,
      showDragHandle: true,
      shape: RoundedRectangleBorder(
        side: BorderSide(color: colors.ink, width: shapes.outlineThick),
        borderRadius: BorderRadius.vertical(top: Radius.circular(shapes.radiusLarge)),
      ),
    ),
    inputDecorationTheme: InputDecorationThemeData(
      filled: true,
      fillColor: colors.card,
      labelStyle: typography.bodyMedium,
      floatingLabelStyle: typography.labelMedium,
      helperStyle: typography.caption,
      helperMaxLines: 3,
      counterStyle: typography.caption,
      enabledBorder: fieldBorder(colors.ink, shapes.outlineThin),
      focusedBorder: fieldBorder(colors.info, shapes.outlineThick),
    ),
    textSelectionTheme: TextSelectionThemeData(
      cursorColor: colors.ink,
      selectionColor: colors.primary,
      selectionHandleColor: colors.info,
    ),
    extensions: [colors, typography, shapes, GameSpacing.standard, GameSizes.standard],
  );
}
