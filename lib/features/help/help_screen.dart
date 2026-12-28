import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/route_paths.dart';
import '../../app/theme/game_scene.dart';
import '../../app/theme/game_theme_context.dart';
import '../../app/widgets/content_gate.dart';
import '../../app/widgets/dashed_divider.dart';
import '../../app/widgets/game_card.dart';
import '../../app/widgets/game_screen_frame.dart';
import '../../app/widgets/ribbon_banner.dart';
import '../../app/widgets/screen_header.dart';
import '../../core/content/help_contact.dart';
import '../../l10n/generated/app_localizations.dart';

class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    return ContentGate(
      builder: (context, content) {
        final contacts = content.bundle.helpContacts;
        final typography = context.gameTypography;
        final spacing = context.gameSpacing;
        return GameScreenFrame(
          scene: GameScene.day,
          header: ScreenHeader(
            title: strings.helpScreenTitle,
            backLabel: strings.backToMenuTooltip,
            onBack: () => context.go(RoutePaths.menu),
            tone: RibbonTone.neutral,
          ),
          children: [
            GameCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(strings.helpIntro, style: typography.bodyLarge),
                  SizedBox(height: spacing.medium),
                  if (contacts.isEmpty)
                    Text(strings.helpContactsPending, style: typography.bodyMedium),
                  for (final (index, contact) in contacts.indexed) ...[
                    if (index > 0) ...[
                      SizedBox(height: spacing.small),
                      const DashedDivider(),
                      SizedBox(height: spacing.small),
                    ],
                    _ContactEntry(contact: contact),
                  ],
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class _ContactEntry extends StatelessWidget {
  const _ContactEntry({required this.contact});

  final HelpContact contact;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final typography = context.gameTypography;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(contact.name, style: typography.titleMedium),
        Text(contact.description, style: typography.bodyMedium),
        SelectableText(
          contact.contact ?? strings.helpContactPending,
          style: typography.bodyMedium.copyWith(color: context.gameColors.info),
        ),
        if (contact.lastCheckedOn case final lastCheckedOn?)
          Text(strings.helpLastChecked(lastCheckedOn), style: typography.caption),
      ],
    );
  }
}
