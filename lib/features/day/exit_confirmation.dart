import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/theme/game_theme_context.dart';
import '../../app/widgets/chunky_button.dart';
import '../../app/widgets/game_dialog.dart';
import '../../core/session/session_providers.dart';
import '../../l10n/generated/app_localizations.dart';

Future<bool> confirmLeavingRun(BuildContext context) async {
  final session = ProviderScope.containerOf(context).read(runSessionProvider).value;
  if (session == null || !session.hasRunInProgress) {
    return true;
  }
  final strings = AppLocalizations.of(context);
  final isConfirmed = await showGameDialog<bool>(
    context,
    builder: (dialogContext) => GameDialog(
      title: strings.exitToMenuTitle,
      actions: [
        ChunkyButton(
          label: strings.stayButton,
          variant: ChunkyButtonVariant.primary,
          onPressed: () => Navigator.of(dialogContext).pop(false),
        ),
        ChunkyButton(
          label: strings.exitToMenuConfirm,
          onPressed: () => Navigator.of(dialogContext).pop(true),
        ),
      ],
      child: Text(strings.exitToMenuMessage, style: dialogContext.gameTypography.bodyLarge),
    ),
  );
  return isConfirmed ?? false;
}
