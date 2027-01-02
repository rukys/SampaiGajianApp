import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/route_paths.dart';
import '../../app/theme/game_scene.dart';
import '../../app/theme/game_theme_context.dart';
import '../../app/widgets/chunky_button.dart';
import '../../app/widgets/content_gate.dart';
import '../../app/widgets/counter_pill.dart';
import '../../app/widgets/framed_illustration.dart';
import '../../app/widgets/game_card.dart';
import '../../app/widgets/game_dialog.dart';
import '../../app/widgets/game_screen_frame.dart';
import '../../app/widgets/screen_header.dart';
import '../../app/widgets/star_row.dart';
import '../../app/widgets/text_size_check.dart';
import '../../core/content/ending_definition.dart';
import '../../core/session/session_providers.dart';
import '../../l10n/generated/app_localizations.dart';
import 'ending_tile.dart';

class EndingGalleryScreen extends StatelessWidget {
  const EndingGalleryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ContentGate(
      builder: (context, content) => _EndingGalleryView(endings: content.bundle.endings),
    );
  }
}

class _EndingGalleryView extends ConsumerWidget {
  const _EndingGalleryView({required this.endings});

  final List<EndingDefinition> endings;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = AppLocalizations.of(context);
    final progressValue = ref.watch(progressProvider);
    if (progressValue.isLoading) {
      return const LoadingScreen();
    }
    final seenTypes = progressValue.value?.seenEndings ?? const [];
    final seenCount = endings.where((ending) => seenTypes.contains(ending.type)).length;
    final isEmpty = seenCount == 0;
    return GameScreenFrame(
      scene: GameScene.day,
      header: ScreenHeader(
        title: strings.endingGalleryScreenTitle,
        backLabel: strings.backToMenuTooltip,
        onBack: () => context.go(RoutePaths.menu),
        trailing: CounterPill(
          text: strings.endingsSeenCounter(seenCount, endings.length),
          semanticLabel: strings.endingsSeenSemantics(seenCount, endings.length),
        ),
      ),
      footer: isEmpty
          ? ChunkyButton(
              label: strings.playButton,
              variant: ChunkyButtonVariant.primary,
              onPressed: () => context.go(RoutePaths.levelSelect),
            )
          : null,
      children: [
        if (isEmpty)
          GameCard(
            child: Text(strings.endingGalleryEmpty, style: context.gameTypography.bodyLarge),
          ),
        GameCard(
          child: _EndingGrid(
            tiles: [
              for (final ending in endings)
                seenTypes.contains(ending.type)
                    ? SeenEndingTile(ending: ending, onPressed: () => _showEnding(context, ending))
                    : UnseenEndingTile(hint: ending.hint),
            ],
          ),
        ),
      ],
    );
  }

  Future<void> _showEnding(BuildContext context, EndingDefinition ending) {
    return showGameDialog<void>(
      context,
      builder: (dialogContext) => GameDialog(
        title: ending.title,
        actions: [
          ChunkyButton(
            label: AppLocalizations.of(dialogContext).closeButton,
            onPressed: () => Navigator.of(dialogContext).pop(),
          ),
        ],
        child: _EndingDetails(ending: ending),
      ),
    );
  }
}

class _EndingGrid extends StatelessWidget {
  const _EndingGrid({required this.tiles});

  static const _columnCount = 2;

  final List<Widget> tiles;

  @override
  Widget build(BuildContext context) {
    final spacing = context.gameSpacing;
    final columnCount = isTextTooLargeForRow(context) ? 1 : _columnCount;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var start = 0; start < tiles.length; start += columnCount) ...[
          if (start > 0) SizedBox(height: spacing.large),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (var index = start; index < start + columnCount; index++) ...[
                if (index > start) SizedBox(width: spacing.medium),
                Expanded(child: index < tiles.length ? tiles[index] : const SizedBox()),
              ],
            ],
          ),
        ],
      ],
    );
  }
}

class _EndingDetails extends StatelessWidget {
  const _EndingDetails({required this.ending});

  final EndingDefinition ending;

  @override
  Widget build(BuildContext context) {
    final typography = context.gameTypography;
    final spacing = context.gameSpacing;
    final sizes = context.gameSizes;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (ending.illustration case final illustration?) ...[
          Center(
            child: SizedBox(
              width: sizes.endingIllustrationWidth,
              child: FramedIllustration(
                illustration: illustration,
                aspectRatio: sizes.endingIllustrationAspect,
              ),
            ),
          ),
          SizedBox(height: spacing.mediumSmall),
        ],
        Center(child: StarRow(filledCount: ending.stars)),
        SizedBox(height: spacing.mediumSmall),
        Text(ending.text, style: typography.bodyLarge),
        SizedBox(height: spacing.mediumSmall),
        Text(ending.closingLine, style: typography.bodyMedium),
      ],
    );
  }
}
