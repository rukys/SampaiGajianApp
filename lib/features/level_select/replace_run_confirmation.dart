import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/theme/game_theme_context.dart';
import '../../app/widgets/chunky_button.dart';
import '../../app/widgets/game_dialog.dart';
import '../../core/session/session_providers.dart';
import '../../l10n/generated/app_localizations.dart';

Future<bool> confirmReplacingRun(BuildContext context, WidgetRef ref) async {
  final session = await ref.read(runSessionProvider.future);
  if (!session.hasRunInProgress) {
    return true;
  }
  if (!context.mounted) {
    return false;
  }
  final strings = AppLocalizations.of(context);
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
