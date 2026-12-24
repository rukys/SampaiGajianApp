import 'package:material_ui/material_ui.dart';

import '../../app/theme/game_scene.dart';
import '../../app/theme/game_theme_context.dart';
import '../../app/widgets/game_card.dart';
import '../../app/widgets/scene_background.dart';
import '../../l10n/generated/app_localizations.dart';

class SceneSwatches extends StatelessWidget {
  const SceneSwatches({super.key});

  static const _swatchHeight = 160.0;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final spacing = context.gameSpacing;
    final scenes = {
      GameScene.day: strings.debugSceneDay,
      GameScene.night: strings.debugSceneNight,
      GameScene.ending: strings.debugSceneEnding,
      GameScene.endingPlain: strings.debugSceneEndingPlain,
    };
    return Wrap(
      spacing: spacing.small,
      runSpacing: spacing.small,
      children: [
        for (final MapEntry(key: scene, value: label) in scenes.entries)
          SizedBox(
            width: _swatchHeight,
            height: _swatchHeight,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(context.gameShapes.radiusLarge),
              child: SceneBackground(
                scene: scene,
                child: Center(
                  child: GameCard(child: Text(label, style: context.gameTypography.labelMedium)),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
