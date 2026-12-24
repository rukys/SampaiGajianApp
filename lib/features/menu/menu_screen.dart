import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/route_paths.dart';
import '../../app/theme/game_scene.dart';
import '../../app/theme/game_theme_context.dart';
import '../../app/widgets/game_screen_frame.dart';
import '../../app/widgets/simple_card.dart';
import '../../core/session/session_providers.dart';
import '../../l10n/generated/app_localizations.dart';

class MenuScreen extends ConsumerWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = AppLocalizations.of(context);
    final typography = context.gameTypography;
    final session = ref.watch(runSessionProvider);
    final hasContentError = ref.watch(contentProvider).hasError;
    final otherMenus = {
      RoutePaths.endingGallery: strings.endingGalleryScreenTitle,
      RoutePaths.sources: strings.sourcesScreenTitle,
      RoutePaths.help: strings.helpScreenTitle,
      RoutePaths.settings: strings.settingsScreenTitle,
      RoutePaths.about: strings.aboutScreenTitle,
    };
    return GameScreenFrame(
      scene: GameScene.day,
      children: [
        SimpleCard(
          child: Column(
            children: [
              Text(strings.appTitle, style: typography.displayMedium, textAlign: TextAlign.center),
              Text(strings.prototypeNotice, style: typography.caption, textAlign: TextAlign.center),
            ],
          ),
        ),
        if (hasContentError) SimpleCard(child: Text(strings.contentLoadFailed)),
        if (session.value?.savedRunWasDiscarded ?? false)
          SimpleCard(child: Text(strings.savedRunDiscarded)),
        FilledButton(
          onPressed: () => context.go(RoutePaths.levelSelect),
          child: Text(strings.playButton),
        ),
        if (session.value?.run != null)
          OutlinedButton(
            onPressed: () => context.go(RoutePaths.play),
            child: Text(strings.continueButton),
          ),
        for (final MapEntry(key: path, value: label) in otherMenus.entries)
          TextButton(onPressed: () => context.go(path), child: Text(label)),
      ],
    );
  }
}
