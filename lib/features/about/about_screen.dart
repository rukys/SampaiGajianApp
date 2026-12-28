import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/app_info.dart';
import '../../app/route_paths.dart';
import '../../app/theme/game_scene.dart';
import '../../app/theme/game_theme_context.dart';
import '../../app/widgets/game_card.dart';
import '../../app/widgets/game_screen_frame.dart';
import '../../app/widgets/screen_header.dart';
import '../../l10n/generated/app_localizations.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final typography = context.gameTypography;
    final spacing = context.gameSpacing;
    return GameScreenFrame(
      scene: GameScene.day,
      header: ScreenHeader(
        title: strings.aboutScreenTitle,
        backLabel: strings.backToMenuTooltip,
        onBack: () => context.go(RoutePaths.menu),
      ),
      children: [
        GameCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(strings.appTitle, style: typography.titleLarge),
              Text(strings.aboutVersion(AppInfo.version), style: typography.caption),
              SizedBox(height: spacing.mediumSmall),
              Text(strings.aboutDescription, style: typography.bodyMedium),
              SizedBox(height: spacing.mediumSmall),
              Text(strings.aboutDisclaimer, style: typography.titleMedium),
              SizedBox(height: spacing.mediumSmall),
              Text(strings.aboutPrivacy, style: typography.bodyMedium),
              SizedBox(height: spacing.mediumSmall),
              Text(strings.sourcesCityNote, style: typography.bodyMedium),
            ],
          ),
        ),
      ],
    );
  }
}
