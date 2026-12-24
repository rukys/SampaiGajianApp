import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/formatting/rupiah_format.dart';
import '../../app/route_paths.dart';
import '../../app/theme/game_scene.dart';
import '../../app/theme/game_theme_context.dart';
import '../../app/widgets/game_screen_frame.dart';
import '../../app/widgets/screen_header.dart';
import '../../app/widgets/simple_card.dart';
import '../../core/content/level_definition.dart';
import '../../core/session/session_providers.dart';
import '../../l10n/generated/app_localizations.dart';

class LevelSelectScreen extends ConsumerWidget {
  const LevelSelectScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = AppLocalizations.of(context);
    final levels = ref.watch(contentProvider).value?.bundle.levels ?? const <LevelDefinition>[];
    return GameScreenFrame(
      scene: GameScene.day,
      header: ScreenHeader(
        title: strings.levelSelectScreenTitle,
        backLabel: strings.menuButton,
        onBack: () => context.go(RoutePaths.menu),
      ),
      children: [for (final level in levels) _LevelCard(level: level)],
    );
  }
}

class _LevelCard extends ConsumerWidget {
  const _LevelCard({required this.level});

  final LevelDefinition level;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = AppLocalizations.of(context);
    final typography = context.gameTypography;
    final spacing = context.gameSpacing;
    return SimpleCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(strings.levelLabel(level.number), style: typography.caption),
          Text(level.characterName, style: typography.titleLarge),
          Text(
            strings.levelSummary(level.daysPerRun, formatRupiah(level.salaryRupiah ?? 0)),
            style: typography.bodyMedium,
          ),
          SizedBox(height: spacing.mediumSmall),
          FilledButton(
            onPressed: () => _startLevel(context, ref),
            child: Text(strings.startLevelButton(level.characterName)),
          ),
        ],
      ),
    );
  }

  Future<void> _startLevel(BuildContext context, WidgetRef ref) async {
    final strings = AppLocalizations.of(context);
    final hasRunInProgress = ref.read(runSessionProvider).value?.hasRunInProgress ?? false;
    if (hasRunInProgress && !await _confirmReplaceRun(context, strings)) {
      return;
    }
    final isStarted = await ref.read(runSessionProvider.notifier).startNewRun(level.id);
    if (!context.mounted) {
      return;
    }
    if (isStarted) {
      context.go(RoutePaths.play);
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(strings.runStartFailed)));
  }

  Future<bool> _confirmReplaceRun(BuildContext context, AppLocalizations strings) async {
    final isConfirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(strings.replaceRunTitle),
        content: Text(strings.replaceRunMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(strings.cancelButton),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(strings.replaceRunConfirm),
          ),
        ],
      ),
    );
    return isConfirmed ?? false;
  }
}
