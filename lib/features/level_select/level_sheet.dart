import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/assets/svg_assets.dart';
import '../../app/formatting/rupiah_format.dart';
import '../../app/theme/game_theme_context.dart';
import '../../app/widgets/chunky_button.dart';
import '../../app/widgets/game_dialog.dart';
import '../../app/widgets/game_svg.dart';
import '../../app/widgets/ribbon_banner.dart';
import '../../app/widgets/star_row.dart';
import '../../core/content/level_definition.dart';
import '../../core/session/level_access.dart';
import '../../core/session/session_providers.dart';
import '../../l10n/generated/app_localizations.dart';
import 'map_stop.dart';

Future<bool> showLevelSheet(BuildContext context, {required MapStop stop}) async {
  final isStartRequested = await showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (sheetContext) => _LevelSheet(stop: stop),
  );
  return isStartRequested ?? false;
}

class _LevelSheet extends StatelessWidget {
  const _LevelSheet({required this.stop});

  final MapStop stop;

  @override
  Widget build(BuildContext context) {
    final spacing = context.gameSpacing;
    return SafeArea(
      child: Center(
        heightFactor: 1,
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: spacing.maxContentWidth),
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(
              spacing.screenEdgePhone,
              0,
              spacing.screenEdgePhone,
              spacing.large,
            ),
            child: switch (stop.access) {
              LevelPlayable(:final level) => _PlayableLevelDetails(stop: stop, level: level),
              LevelLocked(:final previousLevelNumber, :final requiredDay) => _ClosedLevelDetails(
                stop: stop,
                title: AppLocalizations.of(context).lockedLevelTitle,
                message: AppLocalizations.of(context)
                    .lockedLevelMessage(previousLevelNumber, requiredDay),
              ),
              LevelInPreparation() => _ClosedLevelDetails(
                stop: stop,
                title: AppLocalizations.of(context).levelInPreparationTitle,
                message: AppLocalizations.of(context).levelInPreparationMessage,
              ),
            },
          ),
        ),
      ),
    );
  }
}

class _PlayableLevelDetails extends ConsumerWidget {
  const _PlayableLevelDetails({required this.stop, required this.level});

  final MapStop stop;
  final LevelDefinition level;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = AppLocalizations.of(context);
    final typography = context.gameTypography;
    final spacing = context.gameSpacing;
    final portrait = level.portrait;
    final salary = level.salaryRupiah;
    final goal = ref.watch(contentProvider).value?.bundle.goalsOf(level.number).firstOrNull;
    final hasReachedGoal = ref.watch(progressProvider).value?.hasReachedGoalOf(level.id) ?? false;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Center(
          child: RibbonBanner(text: strings.locationLevelLabel(level.number, stop.locationName)),
        ),
        SizedBox(height: spacing.medium),
        if (portrait != null)
          Center(
            child: GameSvg(
              assetPath: SvgAssets.illustration(portrait),
              size: Size.square(context.gameSizes.portrait),
            ),
          ),
        SizedBox(height: spacing.small),
        Text(level.characterName, style: typography.titleLarge, textAlign: TextAlign.center),
        if (level.characterSummary case final summary?)
          Text(summary, style: typography.bodyMedium, textAlign: TextAlign.center),
        SizedBox(height: spacing.small),
        Text(
          strings.levelSummary(level.daysPerRun, salary == null ? '' : formatRupiah(salary)),
          style: typography.bodyMedium,
          textAlign: TextAlign.center,
        ),
        if (goal != null)
          Text(
            hasReachedGoal
                ? strings.levelGoalReached(goal.title)
                : strings.levelGoalLine(goal.title, formatRupiah(goal.priceRupiah)),
            style: typography.bodyMedium,
            textAlign: TextAlign.center,
          ),
        SizedBox(height: spacing.medium),
        Text(strings.bestStarsLabel, style: typography.labelMedium, textAlign: TextAlign.center),
        SizedBox(height: spacing.extraSmall),
        Center(child: StarRow(filledCount: stop.bestStars)),
        SizedBox(height: spacing.large),
        ChunkyButton(
          label: strings.startLevelButton(level.characterName),
          variant: ChunkyButtonVariant.primary,
          onPressed: () => _requestStart(context, ref),
        ),
      ],
    );
  }

  Future<void> _requestStart(BuildContext context, WidgetRef ref) async {
    final strings = AppLocalizations.of(context);
    final navigator = Navigator.of(context);
    final hasRunInProgress = ref.read(runSessionProvider).value?.hasRunInProgress ?? false;
    if (hasRunInProgress && !await _confirmReplaceRun(context, strings)) {
      return;
    }
    navigator.pop(true);
  }

  Future<bool> _confirmReplaceRun(BuildContext context, AppLocalizations strings) async {
    final isConfirmed = await showGameDialog<bool>(
      context,
      builder: (dialogContext) => GameDialog(
        title: strings.replaceRunTitle,
        actions: [
          ChunkyButton(
            label: strings.replaceRunConfirm,
            variant: ChunkyButtonVariant.danger,
            onPressed: () => Navigator.of(dialogContext).pop(true),
          ),
          ChunkyButton(
            label: strings.cancelButton,
            onPressed: () => Navigator.of(dialogContext).pop(false),
          ),
        ],
        child: Text(strings.replaceRunMessage, style: dialogContext.gameTypography.bodyLarge),
      ),
    );
    return isConfirmed ?? false;
  }
}

class _ClosedLevelDetails extends StatelessWidget {
  const _ClosedLevelDetails({required this.stop, required this.title, required this.message});

  final MapStop stop;
  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final typography = context.gameTypography;
    final spacing = context.gameSpacing;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Center(
          child: RibbonBanner(text: title, tone: RibbonTone.neutral),
        ),
        SizedBox(height: spacing.medium),
        Text(
          strings.locationLevelLabel(stop.levelNumber, stop.locationName),
          style: typography.titleMedium,
          textAlign: TextAlign.center,
        ),
        SizedBox(height: spacing.small),
        Text(message, style: typography.bodyLarge, textAlign: TextAlign.center),
        SizedBox(height: spacing.large),
        ChunkyButton(label: strings.closeButton, onPressed: () => Navigator.of(context).pop()),
      ],
    );
  }
}
