import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/session/character_name.dart';
import '../../l10n/generated/app_localizations.dart';
import '../theme/game_theme_context.dart';

class CharacterNameField extends StatelessWidget {
  const CharacterNameField({
    super.key,
    required this.controller,
    required this.originalName,
    this.onSubmitted,
  });

  final TextEditingController controller;
  final String originalName;
  final VoidCallback? onSubmitted;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    return TextField(
      controller: controller,
      maxLength: characterNameMaxLength,
      inputFormatters: [FilteringTextInputFormatter.deny(charactersOutsideNames)],
      style: context.gameTypography.titleMedium,
      textCapitalization: TextCapitalization.words,
      textInputAction: TextInputAction.done,
      keyboardType: TextInputType.name,
      autocorrect: false,
      enableSuggestions: false,
      enableIMEPersonalizedLearning: false,
      autofillHints: null,
      onSubmitted: (_) => onSubmitted?.call(),
      onTapOutside: (_) => FocusManager.instance.primaryFocus?.unfocus(),
      decoration: InputDecoration(
        labelText: strings.characterNameFieldLabel,
        helperText: strings.characterNameFieldHelper(originalName),
      ),
    );
  }
}
