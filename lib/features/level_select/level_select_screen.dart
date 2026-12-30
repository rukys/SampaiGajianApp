import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/assets/svg_assets.dart';
import '../../app/route_paths.dart';
import '../../app/theme/game_motion.dart';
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
import 'map_walk.dart';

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

class _CityMapView extends ConsumerStatefulWidget {
  const _CityMapView({required this.content});

  final LoadedContent content;

  @override
  ConsumerState<_CityMapView> createState() => _CityMapViewState();
}

class _CityMapViewState extends ConsumerState<_CityMapView> with SingleTickerProviderStateMixin {
  late final AnimationController _walkProgress;
  MapWalk? _walk;

  @override
  void initState() {
    super.initState();
    _walkProgress = AnimationController(vsync: this, duration: GameMotion.mapWalk);
  }

  @override
  void dispose() {
    _walkProgress.dispose();
    super.dispose();
  }

  Future<void> _openStop(MapStop stop, List<MapStop> stops) async {
    final isStartRequested = await showLevelSheet(context, stop: stop);
    final access = stop.access;
    if (!isStartRequested || access is! LevelPlayable || !mounted) {
      return;
    }
    await _walkTo(stop, stops, access.level.portrait);
    if (!mounted) {
      return;
    }
    final isStarted = await ref.read(runSessionProvider.notifier).startNewRun(access.level.id);
    if (!mounted) {
      return;
    }
    if (isStarted) {
      context.go(RoutePaths.play);
      return;
    }
    setState(() => _walk = null);
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(AppLocalizations.of(context).runStartFailed)));
  }

  Future<void> _walkTo(MapStop stop, List<MapStop> stops, String? portrait) async {
    final startLevel = stops
        .where((stop) => stop.lastPlayedPortrait != null)
        .firstOrNull
        ?.levelNumber;
    if (startLevel == null || startLevel == stop.levelNumber || portrait == null) {
      return;
    }
    if (MediaQuery.disableAnimationsOf(context)) {
      return;
    }
    setState(() {
      _walk = (fromLevel: startLevel, toLevel: stop.levelNumber, portrait: portrait);
    });
    await _walkProgress.forward(from: 0);
  }

  MapWalker? _walkerOnRoadAbove(int lowerLevel) {
    final walk = _walk;
    if (walk == null || !isOnWalk(walk, lowerLevel)) {
      return null;
    }
    final interval = walkIntervalFor(walk, lowerLevel);
    return (
      portrait: walk.portrait,
      share: CurvedAnimation(
        parent: _walkProgress,
        curve: Interval(interval.start, interval.end, curve: GameMotion.mapWalkCurve),
      ),
      isGoingUp: walk.toLevel > walk.fromLevel,
    );
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final progress = ref.watch(progressProvider).value ?? const PlayerProgress();
    final bundle = widget.content.bundle;
    final stops = mapStopsFor(bundle, progress);
    final maxStars = stops.length * maxEndingStars;
    final isWalking = _walk != null;
    return AbsorbPointer(
      absorbing: isWalking,
      child: GameScreenFrame(
        scene: GameScene.day,
        startsAtBottom: true,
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
                walker: _walkerOnRoadAbove(stop.levelNumber),
              ),
            _MapIsland(
              stop: stop,
              alignment: index.isEven ? Alignment.centerRight : Alignment.centerLeft,
              isCharacterAway: isWalking,
              onPressed: isWalking ? null : () => _openStop(stop, stops),
            ),
          ],
        ],
      ),
    );
  }
}

class _MapIsland extends StatelessWidget {
  const _MapIsland({
    required this.stop,
    required this.alignment,
    required this.isCharacterAway,
    required this.onPressed,
  });

  final MapStop stop;
  final Alignment alignment;
  final bool isCharacterAway;
  final VoidCallback? onPressed;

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
                Visibility.maintain(
                  visible: !isCharacterAway,
                  child: CharacterAvatar(
                    portrait: portrait,
                    diameter: context.gameSizes.avatarLarge,
                  ),
                ),
                SizedBox(height: spacing.extraSmall),
              ],
              LevelNode(
                levelNumber: stop.levelNumber,
                state: nodeState,
                bestStars: stop.bestStars,
                semanticLabel: semanticLabel,
                onPressed: onPressed,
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
