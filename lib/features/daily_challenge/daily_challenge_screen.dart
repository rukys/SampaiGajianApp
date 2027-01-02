import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/formatting/rupiah_format.dart';
import '../../app/route_paths.dart';
import '../../app/theme/game_scene.dart';
import '../../app/theme/game_theme_context.dart';
import '../../app/widgets/activity_row.dart';
import '../../app/widgets/character_avatar.dart';
import '../../app/widgets/content_gate.dart';
import '../../app/widgets/game_card.dart';
import '../../app/widgets/game_screen_frame.dart';
import '../../app/widgets/screen_header.dart';
import '../../app/widgets/text_size_check.dart';
import '../../core/content/content_bundle.dart';
import '../../core/content/content_ids.dart';
import '../../core/content/level_definition.dart';
import '../../core/session/daily_challenge.dart';
import '../../core/session/level_access.dart';
import '../../core/session/player_progress.dart';
import '../../core/session/session_providers.dart';
import '../../core/settings/settings_providers.dart';
import '../../l10n/generated/app_localizations.dart';
import '../level_select/replace_run_confirmation.dart';

class DailyChallengeScreen extends StatelessWidget {
  const DailyChallengeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ContentGate(builder: (context, content) => _DailyChallengeView(content: content.bundle));
  }
}

class _DailyChallengeView extends ConsumerWidget {
  const _DailyChallengeView({required this.content});

  final ContentBundle content;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = AppLocalizations.of(context);
    final typography = context.gameTypography;
    final progress = ref.watch(progressProvider).value ?? const PlayerProgress();
    final unlockAllLevels = ref.watch(unlockAllLevelsProvider);
    final today = ref.watch(todaySourceProvider)();
    return GameScreenFrame(
      scene: GameScene.day,
      startsAtBottom: !isTextTooLargeForRow(context),
      header: ScreenHeader(
        title: strings.dailyChallengeTitle,
        backLabel: strings.backToMenuTooltip,
        onBack: () => context.go(RoutePaths.menu),
      ),
      children: [
        GameCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                strings.challengeDateLabel(today.asDateTime),
                style: typography.titleLarge,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: context.gameSpacing.small),
              Text(strings.dailyChallengeExplanation, style: typography.bodyMedium),
            ],
          ),
        ),
        for (final level in content.levels)
          _ChallengeLevelRow(
            level: level,
            locationName: content.city?.locationNameFor(level.number) ?? '',
            access: levelAccessFor(
              levelNumber: level.number,
              content: content,
              progress: progress,
              unlockAllLevels: unlockAllLevels,
            ),
            bestResult: progress.dailyChallengeResultOrNull(today, level.id),
            onPressed: () => _start(context, ref, levelId: level.id, challengeDate: today),
          ),
      ],
    );
  }

  Future<void> _start(
    BuildContext context,
    WidgetRef ref, {
    required LevelId levelId,
    required ChallengeDate challengeDate,
  }) async {
    final controller = ref.read(runSessionProvider.notifier);
    if (!await confirmReplacingRun(context, ref)) {
      return;
    }
    final isStarted = await controller.startNewRun(levelId, challengeDate: challengeDate);
    if (!context.mounted) {
      return;
    }
    if (isStarted) {
      context.go(RoutePaths.play);
      return;
    }
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(AppLocalizations.of(context).runStartFailed)));
  }
}

class _ChallengeLevelRow extends StatelessWidget {
  const _ChallengeLevelRow({
    required this.level,
    required this.locationName,
    required this.access,
    required this.bestResult,
    required this.onPressed,
  });

  final LevelDefinition level;
  final String locationName;
  final LevelAccess access;
  final DailyChallengeResult? bestResult;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final label = strings.locationLevelLabel(level.number, locationName);
    final bestResult = this.bestResult;
    final description = switch (access) {
      LevelPlayable() when bestResult != null => strings.challengeBestToday(
        bestResult.stars,
        formatRupiah(bestResult.finalMoneyRupiah),
        formatRupiah(bestResult.outstandingDebtRupiah),
      ),
      LevelPlayable() => strings.challengeNotPlayedToday,
      LevelLocked(:final previousLevelNumber, :final requiredDay) => strings.lockedLevelMessage(
        previousLevelNumber,
        requiredDay,
      ),
      LevelInPreparation() => strings.levelInPreparationMessage,
    };
    final portrait = level.portrait;
    return ActivityRow(
      label: label,
      description: description,
      semanticLabel: strings.challengeLevelSemantics(label, description),
      leading: portrait == null
          ? null
          : CharacterAvatar(portrait: portrait, diameter: context.gameSizes.touchTarget),
      onPressed: access is LevelPlayable ? onPressed : null,
    );
  }
}
