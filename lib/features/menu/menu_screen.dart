import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/assets/svg_assets.dart';
import '../../app/route_paths.dart';
import '../../app/theme/game_motion.dart';
import '../../app/theme/game_scene.dart';
import '../../app/theme/game_theme_context.dart';
import '../../app/widgets/ambient_clock.dart';
import '../../app/widgets/chunky_button.dart';
import '../../app/widgets/circle_icon_button.dart';
import '../../app/widgets/content_gate.dart';
import '../../app/widgets/effect_chip.dart';
import '../../app/widgets/entrance_motion.dart';
import '../../app/widgets/game_dialog.dart';
import '../../app/widgets/game_screen_frame.dart';
import '../../app/widgets/game_svg.dart';
import '../../app/widgets/height_reporter.dart';
import '../../app/widgets/ribbon_banner.dart';
import '../../app/widgets/text_size_check.dart';
import '../../core/content/content_bundle.dart';
import '../../core/platform/sound_service.dart';
import '../../core/session/session_providers.dart';
import '../../core/settings/settings_providers.dart';
import '../../l10n/generated/app_localizations.dart';
import 'city/city_life.dart';
import 'city/city_panorama.dart';
import 'city/drifting_clouds.dart';
import 'city/resident_portrait.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ContentGate(builder: (context, content) => _MenuView(content: content.bundle));
  }
}

class _MenuView extends ConsumerStatefulWidget {
  const _MenuView({required this.content});

  final ContentBundle content;

  @override
  ConsumerState<_MenuView> createState() => _MenuViewState();
}

class _MenuViewState extends ConsumerState<_MenuView> {
  final _buttonsHeight = ValueNotifier<double?>(null);
  var _isDiscardNoticeScheduled = false;

  @override
  void dispose() {
    _buttonsHeight.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final spacing = context.gameSpacing;
    final session = ref.watch(runSessionProvider).value;
    if (session != null && session.savedRunWasDiscarded && !_isDiscardNoticeScheduled) {
      _isDiscardNoticeScheduled = true;
      WidgetsBinding.instance.addPostFrameCallback((_) => _showDiscardNotice());
    }
    final iconSize = Size.square(context.gameSizes.appIcon);
    final hasRunInProgress = session?.run != null;
    final areButtonsInList = isTextTooLargeForRow(context);
    final buttons = HeightReporter(
      height: _buttonsHeight,
      child: _MenuButtons(hasRunInProgress: hasRunInProgress),
    );
    return GameScreenFrame(
      scene: GameScene.day,
      backdrop: ValueListenableBuilder(
        valueListenable: _buttonsHeight,
        builder: (context, buttonsHeight, child) => _MenuCity(
          content: widget.content,
          buttonsHeight:
              buttonsHeight ?? _shortestButtonsHeight(rowCount: hasRunInProgress ? 4 : 3),
        ),
      ),
      header: Padding(
        padding: EdgeInsets.only(top: spacing.small),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            CircleIconButton(
              icon: GameSvg(assetPath: SvgAssets.info, size: iconSize),
              semanticLabel: strings.aboutScreenTitle,
              onPressed: () => context.go(RoutePaths.about),
            ),
            SizedBox(width: spacing.small),
            CircleIconButton(
              icon: GameSvg(assetPath: SvgAssets.settings, size: iconSize),
              semanticLabel: strings.settingsScreenTitle,
              onPressed: () => context.go(RoutePaths.settings),
            ),
          ],
        ),
      ),
      footer: areButtonsInList ? null : buttons,
      children: [
        SizedBox(height: spacing.large),
        EntranceMotion(
          duration: GameMotion.titleDrop,
          curve: GameMotion.titleDropCurve,
          builder: (context, share, child) => FractionalTranslation(
            translation: Offset(0, share - 1),
            child: Opacity(opacity: share.clamp(0, 1), child: child),
          ),
          child: Center(
            child: RibbonBanner(text: strings.appTitle, size: RibbonSize.ending),
          ),
        ),
        Center(
          child: EffectChip(text: strings.prototypeNotice, tone: EffectTone.neutral),
        ),
        if (areButtonsInList) buttons,
      ],
    );
  }

  double _shortestButtonsHeight({required int rowCount}) {
    final gap = context.gameSpacing.mediumSmall;
    return (context.gameSizes.buttonMinHeight + gap) * rowCount - gap;
  }

  Future<void> _showDiscardNotice() async {
    if (!mounted) {
      return;
    }
    final strings = AppLocalizations.of(context);
    await showGameDialog<void>(
      context,
      builder: (dialogContext) => GameDialog(
        title: strings.corruptSaveTitle,
        tone: RibbonTone.neutral,
        actions: [
          ChunkyButton(
            label: strings.startNewRoundButton,
            variant: ChunkyButtonVariant.primary,
            onPressed: () => Navigator.of(dialogContext).pop(),
          ),
        ],
        child: Text(strings.savedRunDiscarded, style: dialogContext.gameTypography.bodyLarge),
      ),
    );
    if (mounted) {
      ref.read(runSessionProvider.notifier).acknowledgeDiscardedRun();
    }
  }
}

class _MenuButtons extends StatelessWidget {
  const _MenuButtons({required this.hasRunInProgress});

  final bool hasRunInProgress;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final spacing = context.gameSpacing;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (hasRunInProgress) ...[
          ChunkyButton(
            label: strings.continueButton,
            variant: ChunkyButtonVariant.primary,
            onPressed: () => context.go(RoutePaths.play),
          ),
          SizedBox(height: spacing.mediumSmall),
        ],
        ChunkyButton(
          label: strings.playButton,
          variant: hasRunInProgress ? ChunkyButtonVariant.secondary : ChunkyButtonVariant.primary,
          onPressed: () => context.go(RoutePaths.levelSelect),
        ),
        SizedBox(height: spacing.mediumSmall),
        _MenuButtonRow(
          first: (label: strings.dailyChallengeMenuButton, path: RoutePaths.dailyChallenge),
          second: (label: strings.endingGalleryMenuButton, path: RoutePaths.endingGallery),
        ),
        SizedBox(height: spacing.mediumSmall),
        _MenuButtonRow(
          first: (label: strings.sourcesScreenTitle, path: RoutePaths.sources),
          second: (label: strings.helpScreenTitle, path: RoutePaths.help),
        ),
      ],
    );
  }
}

typedef _MenuDestination = ({String label, String path});

class _MenuButtonRow extends StatelessWidget {
  const _MenuButtonRow({required this.first, required this.second});

  final _MenuDestination first;
  final _MenuDestination second;

  @override
  Widget build(BuildContext context) {
    final spacing = context.gameSpacing;
    Widget buttonFor(_MenuDestination destination) =>
        ChunkyButton(label: destination.label, onPressed: () => context.go(destination.path));
    if (isTextTooLargeForRow(context)) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          buttonFor(first),
          SizedBox(height: spacing.mediumSmall),
          buttonFor(second),
        ],
      );
    }
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(flex: first.label.length, child: buttonFor(first)),
          SizedBox(width: spacing.mediumSmall),
          Expanded(flex: second.label.length, child: buttonFor(second)),
        ],
      ),
    );
  }
}

class _MenuCity extends ConsumerWidget {
  const _MenuCity({required this.content, required this.buttonsHeight});

  final ContentBundle content;
  final double buttonsHeight;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final spacing = context.gameSpacing;
    final session = ref.watch(runSessionProvider).value;
    final progress = ref.watch(progressProvider).value;
    final isResidentKnown = session != null && progress != null;
    return AmbientClock(
      isRunning: ref.watch(isCityMovingProvider),
      builder: (context, seconds) => Stack(
        fit: StackFit.expand,
        children: [
          DriftingClouds(seconds: seconds),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CityPanorama(
                  life: CityLife(
                    seconds: seconds,
                    onHornHonked: () => ref.read(gameSoundProvider)(GameSound.horn),
                    residentPortrait: isResidentKnown
                        ? residentPortrait(
                            content: content,
                            savedRun: session.run?.state,
                            lastPlayedLevelId: progress.lastPlayedLevelId,
                          )
                        : null,
                  ),
                ),
                ColoredBox(
                  color: context.gameColors.adGrey,
                  child: SizedBox(
                    width: double.infinity,
                    height:
                        buttonsHeight +
                        spacing.mediumSmall +
                        spacing.medium +
                        MediaQuery.paddingOf(context).bottom,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
