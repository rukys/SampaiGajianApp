import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/theme/game_theme_context.dart';
import '../../app/widgets/activity_row.dart';
import '../../app/widgets/character_avatar.dart';
import '../../app/widgets/game_card.dart';
import '../../app/widgets/game_dialog.dart';
import '../../core/content/content_bundle.dart';
import '../../core/content/level_definition.dart';
import '../../core/session/level_access.dart';
import '../../core/session/player_progress.dart';
import '../../core/session/session_providers.dart';
import '../../core/settings/settings_providers.dart';
import '../../l10n/generated/app_localizations.dart';
import 'rename_character_dialog.dart';

class CharacterNamesCard extends ConsumerWidget {
  const CharacterNamesCard({super.key, required this.content});

  final ContentBundle content;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = AppLocalizations.of(context);
    final typography = context.gameTypography;
    final spacing = context.gameSpacing;
    final progress = ref.watch(progressProvider).value ?? const PlayerProgress();
    final unlockAllLevels = ref.watch(unlockAllLevelsProvider);
    final playableLevels = [
      for (final level in content.levels)
        if (levelAccessFor(
          levelNumber: level.number,
          content: content,
          progress: progress,
          unlockAllLevels: unlockAllLevels,
        ) is LevelPlayable)
          level,
    ];
    return GameCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(strings.settingsCharacterNames, style: typography.titleMedium),
          Text(strings.settingsCharacterNamesDescription, style: typography.bodyMedium),
          for (final level in playableLevels) ...[
            SizedBox(height: spacing.mediumSmall),
            _CharacterNameRow(
              level: level,
              name: progress.characterNameFor(level),
              onPressed: () => _rename(context, ref, level, progress.characterNameFor(level)),
            ),
          ],
        ],
      ),
    );
  }

  Future<void> _rename(
    BuildContext context,
    WidgetRef ref,
    LevelDefinition level,
    String currentName,
  ) async {
    final controller = ref.read(progressProvider.notifier);
    final typedName = await showGameDialog<String>(
      context,
      builder: (dialogContext) =>
          RenameCharacterDialog(currentName: currentName, originalName: level.characterName),
    );
    if (typedName != null) {
      await controller.renameCharacter(level, typedName);
    }
  }
}

class _CharacterNameRow extends StatelessWidget {
  const _CharacterNameRow({required this.level, required this.name, required this.onPressed});

  final LevelDefinition level;
  final String name;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final portrait = level.portrait;
    return ActivityRow(
      label: name,
      description: strings.renameCharacterHint(level.number),
      semanticLabel: strings.renameCharacterSemantics(name, level.number),
      leading: portrait == null
          ? null
          : CharacterAvatar(portrait: portrait, diameter: context.gameSizes.touchTarget),
      onPressed: onPressed,
    );
  }
}
