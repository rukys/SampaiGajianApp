import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/route_paths.dart';
import '../../app/theme/game_scene.dart';
import '../../app/theme/game_theme_context.dart';
import '../../app/widgets/chunky_button.dart';
import '../../app/widgets/dashed_divider.dart';
import '../../app/widgets/game_card.dart';
import '../../app/widgets/game_dialog.dart';
import '../../app/widgets/game_screen_frame.dart';
import '../../app/widgets/screen_header.dart';
import '../../core/session/session_providers.dart';
import '../../core/settings/game_settings.dart';
import '../../core/settings/settings_providers.dart';
import '../../l10n/generated/app_localizations.dart';
import 'character_names_card.dart';
import 'setting_switch_row.dart';
import 'text_size_picker.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = AppLocalizations.of(context);
    final typography = context.gameTypography;
    final spacing = context.gameSpacing;
    final settings = ref.watch(settingsProvider).value ?? const GameSettings();
    final controller = ref.read(settingsProvider.notifier);
    final content = ref.watch(contentProvider).value?.bundle;
    final canVibrate = ref.watch(hapticServiceProvider).isSupported;
    return GameScreenFrame(
      scene: GameScene.day,
      header: ScreenHeader(
        title: strings.settingsScreenTitle,
        backLabel: strings.backToMenuTooltip,
        onBack: () => context.go(RoutePaths.menu),
      ),
      children: [
        GameCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(strings.settingsTextSize, style: typography.titleMedium),
              SizedBox(height: spacing.small),
              TextSizePicker(
                selected: settings.textSize,
                onSelected: (option) =>
                    controller.change((current) => current.copyWith(textSize: option)),
              ),
              SizedBox(height: spacing.mediumSmall),
              const DashedDivider(),
              SettingSwitchRow(
                label: strings.settingsSound,
                description: strings.settingsSoundDescription,
                value: settings.isSoundOn,
                onChanged: (isOn) =>
                    controller.change((current) => current.copyWith(isSoundOn: isOn)),
              ),
              if (canVibrate) ...[
                const DashedDivider(),
                SettingSwitchRow(
                  label: strings.settingsVibration,
                  value: settings.isVibrationOn,
                  onChanged: (isOn) =>
                      controller.change((current) => current.copyWith(isVibrationOn: isOn)),
                ),
              ],
              const DashedDivider(),
              SettingSwitchRow(
                label: strings.settingsMovingCity,
                description: strings.settingsMovingCityDescription,
                value: settings.isCityMoving,
                onChanged: (isOn) =>
                    controller.change((current) => current.copyWith(isCityMoving: isOn)),
              ),
              const DashedDivider(),
              SettingSwitchRow(
                label: strings.settingsUnlockAllLevels,
                description: strings.settingsUnlockAllLevelsDescription,
                value: settings.unlockAllLevels,
                onChanged: (isOn) =>
                    controller.change((current) => current.copyWith(unlockAllLevels: isOn)),
              ),
            ],
          ),
        ),
        if (content != null) CharacterNamesCard(content: content),
        GameCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(strings.settingsResetTitle, style: typography.titleMedium),
              Text(strings.settingsResetDescription, style: typography.bodyMedium),
              SizedBox(height: spacing.mediumSmall),
              ChunkyButton(
                label: strings.settingsResetTitle,
                variant: ChunkyButtonVariant.danger,
                onPressed: () => _confirmReset(context, ref),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Future<void> _confirmReset(BuildContext context, WidgetRef ref) async {
    final strings = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final isConfirmed = await showGameDialog<bool>(
      context,
      builder: (dialogContext) => GameDialog(
        title: strings.settingsResetTitle,
        actions: [
          ChunkyButton(
            label: strings.resetProgressConfirmButton,
            variant: ChunkyButtonVariant.danger,
            onPressed: () => Navigator.of(dialogContext).pop(true),
          ),
          ChunkyButton(
            label: strings.cancelButton,
            onPressed: () => Navigator.of(dialogContext).pop(false),
          ),
        ],
        child: Text(
          strings.resetProgressConfirmMessage,
          style: dialogContext.gameTypography.bodyLarge,
        ),
      ),
    );
    if (isConfirmed != true) {
      return;
    }
    await ref.read(progressProvider.notifier).reset();
    await ref.read(runSessionProvider.notifier).discardRun();
    messenger.showSnackBar(SnackBar(content: Text(strings.resetProgressDone)));
  }
}
