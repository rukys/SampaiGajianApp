import 'package:material_ui/material_ui.dart';

import 'game_colors.dart';
import 'game_shapes.dart';
import 'game_sizes.dart';
import 'game_spacing.dart';
import 'game_typography.dart';

extension GameThemeContext on BuildContext {
  GameColors get gameColors => Theme.of(this).extension<GameColors>() ?? GameColors.standard;

  GameTypography get gameTypography =>
      Theme.of(this).extension<GameTypography>() ?? GameTypography.withInk(gameColors.ink);

  GameShapes get gameShapes => Theme.of(this).extension<GameShapes>() ?? GameShapes.standard;

  GameSpacing get gameSpacing => Theme.of(this).extension<GameSpacing>() ?? GameSpacing.standard;

  GameSizes get gameSizes => Theme.of(this).extension<GameSizes>() ?? GameSizes.standard;

  Duration motionDuration(Duration duration) {
    return MediaQuery.disableAnimationsOf(this) ? Duration.zero : duration;
  }
}
