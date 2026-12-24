import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/session/session_providers.dart';
import '../../l10n/generated/app_localizations.dart';

Future<bool> confirmLeavingRun(BuildContext context) async {
  final session = ProviderScope.containerOf(context).read(runSessionProvider).value;
  if (session == null || !session.hasRunInProgress) {
    return true;
  }
  final strings = AppLocalizations.of(context);
  final isConfirmed = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: Text(strings.exitToMenuTitle),
      content: Text(strings.exitToMenuMessage),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(false),
          child: Text(strings.stayButton),
        ),
        FilledButton(
          onPressed: () => Navigator.of(dialogContext).pop(true),
          child: Text(strings.exitToMenuConfirm),
        ),
      ],
    ),
  );
  return isConfirmed ?? false;
}
