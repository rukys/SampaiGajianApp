import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/session/loaded_content.dart';
import '../../core/session/session_providers.dart';
import '../../l10n/generated/app_localizations.dart';
import '../assets/svg_assets.dart';
import '../theme/game_scene.dart';
import '../theme/game_theme_context.dart';
import 'chunky_button.dart';
import 'game_card.dart';
import 'game_screen_frame.dart';
import 'game_svg.dart';
import 'ribbon_banner.dart';

class ContentGate extends ConsumerWidget {
  const ContentGate({super.key, required this.builder});

  final Widget Function(BuildContext context, LoadedContent content) builder;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final contentValue = ref.watch(contentProvider);
    if (contentValue.hasError) {
      return ContentErrorScreen(onRetry: () => ref.invalidate(contentProvider));
    }
    final content = contentValue.value;
    if (content == null) {
      return const LoadingScreen();
    }
    return builder(context, content);
  }
}

class LoadingScreen extends StatelessWidget {
  const LoadingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final spacing = context.gameSpacing;
    return GameScreenFrame(
      scene: GameScene.day,
      children: [
        SizedBox(height: spacing.huge),
        Center(
          child: RibbonBanner(text: strings.appTitle, size: RibbonSize.display),
        ),
        Center(
          child: GameSvg(
            assetPath: SvgAssets.newMonth,
            size: Size(
              context.gameSizes.loadingIllustrationWidth,
              context.gameSizes.loadingIllustrationWidth /
                  context.gameSizes.eventIllustrationAspect,
            ),
          ),
        ),
        Center(
          child: CircularProgressIndicator(
            color: context.gameColors.ink,
            semanticsLabel: strings.loadingLabel,
          ),
        ),
        Text(
          strings.preparingMonth,
          style: context.gameTypography.titleMedium,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}

class ContentErrorScreen extends StatelessWidget {
  const ContentErrorScreen({super.key, required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    return GameScreenFrame(
      scene: GameScene.day,
      children: [
        GameCard(child: Text(strings.contentLoadFailed, style: context.gameTypography.bodyLarge)),
        ChunkyButton(
          label: strings.retryButton,
          variant: ChunkyButtonVariant.primary,
          onPressed: onRetry,
        ),
      ],
    );
  }
}
