import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/assets/svg_assets.dart';
import '../../app/route_paths.dart';
import '../../app/theme/game_scene.dart';
import '../../app/theme/game_theme_context.dart';
import '../../app/widgets/character_avatar.dart';
import '../../app/widgets/content_gate.dart';
import '../../app/widgets/counter_pill.dart';
import '../../app/widgets/game_screen_frame.dart';
import '../../app/widgets/game_svg.dart';
import '../../app/widgets/level_node.dart';
import '../../app/widgets/screen_header.dart';
import '../../core/content/ending_definition.dart';
import '../../core/session/level_access.dart';
import '../../core/session/loaded_content.dart';
import '../../core/session/player_progress.dart';
import '../../core/session/session_providers.dart';
import '../../l10n/generated/app_localizations.dart';
import 'city_map_path.dart';
import 'level_sheet.dart';
import 'map_stop.dart';

const _landmarks = <MapLandmarks>[
  (upper: SvgAssets.factory, lower: SvgAssets.baksoCart),
  (upper: SvgAssets.waterTower, lower: SvgAssets.market),
];

class LevelSelectScreen extends StatelessWidget {
  const LevelSelectScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ContentGate(builder: (context, content) => _CityMapView(content: content));
  }
}

class _CityMapView extends ConsumerWidget {
  const _CityMapView({required this.content});

  final LoadedContent content;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = AppLocalizations.of(context);
    final progress = ref.watch(progressProvider).value ?? const PlayerProgress();
    final bundle = content.bundle;
    final stops = mapStopsFor(bundle, progress);
    final maxStars = stops.length * maxEndingStars;
    return GameScreenFrame(
      scene: GameScene.day,
      header: ScreenHeader(
        title: bundle.city?.name ?? strings.levelSelectScreenTitle,
        backLabel: strings.backToMenuTooltip,
        onBack: () => context.go(RoutePaths.menu),
        trailing: CounterPill(
          text: strings.totalStarsCounter(progress.totalStars, maxStars),
          semanticLabel: strings.starsOutOf(progress.totalStars, maxStars),
          icon: GameSvg(
            assetPath: SvgAssets.star,
            size: Size.square(context.gameSizes.statusIcon),
            currentColor: context.gameColors.primary,
          ),
        ),
      ),
      children: [
        for (final (index, stop) in stops.reversed.indexed) ...[
          if (index > 0)
            CityMapPath(
              isLeftToRight: index.isEven,
              landmarks: _landmarks[index % _landmarks.length],
              hasPassingAngkot: index == stops.length - 1,
            ),
          _MapIsland(
            stop: stop,
            alignment: index.isEven ? Alignment.centerRight : Alignment.centerLeft,
          ),
        ],
      ],
    );
  }
}

class _MapIsland extends StatelessWidget {
  const _MapIsland({required this.stop, required this.alignment});

  final MapStop stop;
  final Alignment alignment;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final colors = context.gameColors;
    final shapes = context.gameShapes;
    final spacing = context.gameSpacing;
    final nodeState = switch (stop.access) {
      LevelPlayable() => stop.isCompleted ? LevelNodeState.completed : LevelNodeState.open,
      LevelLocked() || LevelInPreparation() => LevelNodeState.locked,
    };
    final semanticLabel = switch (stop.access) {
      LevelPlayable() when stop.isCompleted => strings.levelNodeCompleted(
        stop.levelNumber,
        stop.bestStars,
      ),
      LevelPlayable() => strings.levelNodeOpen(stop.levelNumber, stop.locationName),
      LevelLocked() => strings.levelNodeLocked(stop.levelNumber),
      LevelInPreparation() => strings.levelNodePreparing(stop.levelNumber),
    };
    return Align(
      alignment: alignment,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: nodeState == LevelNodeState.locked ? colors.sand : colors.good,
          borderRadius: BorderRadius.circular(shapes.radiusLarge),
          border: Border.all(color: colors.ink, width: shapes.outlineThick),
        ),
        child: Padding(
          padding: EdgeInsets.all(spacing.medium),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (stop.lastPlayedPortrait case final portrait?) ...[
                CharacterAvatar(portrait: portrait, diameter: context.gameSizes.avatarLarge),
                SizedBox(height: spacing.extraSmall),
              ],
              LevelNode(
                levelNumber: stop.levelNumber,
                state: nodeState,
                bestStars: stop.bestStars,
                semanticLabel: semanticLabel,
                onPressed: () => showLevelSheet(context, stop: stop),
              ),
              SizedBox(height: spacing.small),
              ExcludeSemantics(
                child: Text(
                  stop.locationName,
                  style: context.gameTypography.titleMedium,
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
