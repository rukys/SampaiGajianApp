import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/assets/svg_assets.dart';
import '../../app/route_paths.dart';
import '../../app/theme/game_motion.dart';
import '../../app/theme/game_scene.dart';
import '../../app/theme/game_theme_context.dart';
import '../../app/widgets/chunky_button.dart';
import '../../app/widgets/circle_icon_button.dart';
import '../../app/widgets/content_gate.dart';
import '../../app/widgets/effect_chip.dart';
import '../../app/widgets/entrance_motion.dart';
import '../../app/widgets/game_dialog.dart';
import '../../app/widgets/game_screen_frame.dart';
import '../../app/widgets/game_svg.dart';
import '../../app/widgets/ribbon_banner.dart';
import '../../core/session/session_providers.dart';
import '../../l10n/generated/app_localizations.dart';
import 'city_panorama.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ContentGate(builder: (context, content) => const _MenuView());
  }
}

class _MenuView extends ConsumerStatefulWidget {
  const _MenuView();

  @override
  ConsumerState<_MenuView> createState() => _MenuViewState();
}

class _MenuViewState extends ConsumerState<_MenuView> {
  var _isDiscardNoticeScheduled = false;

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
    return GameScreenFrame(
      scene: GameScene.day,
      backdrop: _MenuCity(buttonRowCount: hasRunInProgress ? 3 : 2),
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
      footer: _MenuButtons(hasRunInProgress: hasRunInProgress),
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
      ],
    );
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
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                flex: strings.sourcesScreenTitle.length,
                child: ChunkyButton(
                  label: strings.sourcesScreenTitle,
                  onPressed: () => context.go(RoutePaths.sources),
                ),
              ),
              SizedBox(width: spacing.mediumSmall),
              Expanded(
                flex: strings.helpScreenTitle.length,
                child: ChunkyButton(
                  label: strings.helpScreenTitle,
                  onPressed: () => context.go(RoutePaths.help),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _MenuCity extends StatelessWidget {
  const _MenuCity({required this.buttonRowCount});

  final int buttonRowCount;

  @override
  Widget build(BuildContext context) {
    final spacing = context.gameSpacing;
    final rowHeight = context.gameSizes.buttonMinHeight + spacing.mediumSmall;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const CityPanorama(),
        ColoredBox(
          color: context.gameColors.adGrey,
          child: SizedBox(
            width: double.infinity,
            height:
                rowHeight * buttonRowCount + spacing.medium + MediaQuery.paddingOf(context).bottom,
          ),
        ),
      ],
    );
  }
}
