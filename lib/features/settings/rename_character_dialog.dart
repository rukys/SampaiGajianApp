import 'package:material_ui/material_ui.dart';

import '../../app/widgets/character_name_field.dart';
import '../../app/widgets/chunky_button.dart';
import '../../app/widgets/game_dialog.dart';
import '../../l10n/generated/app_localizations.dart';

class RenameCharacterDialog extends StatefulWidget {
  const RenameCharacterDialog({super.key, required this.currentName, required this.originalName});

  final String currentName;
  final String originalName;

  @override
  State<RenameCharacterDialog> createState() => _RenameCharacterDialogState();
}

class _RenameCharacterDialogState extends State<RenameCharacterDialog> {
  late final TextEditingController _name;

  @override
  void initState() {
    super.initState();
    _name = TextEditingController(text: widget.currentName);
  }

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  void _save() => Navigator.of(context).pop(_name.text);

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    return GameDialog(
      title: strings.renameCharacterTitle,
      actions: [
        ChunkyButton(
          label: strings.saveNameButton,
          variant: ChunkyButtonVariant.primary,
          onPressed: _save,
        ),
        ChunkyButton(label: strings.cancelButton, onPressed: () => Navigator.of(context).pop()),
      ],
      child: CharacterNameField(
        controller: _name,
        originalName: widget.originalName,
        onSubmitted: _save,
      ),
    );
  }
}
