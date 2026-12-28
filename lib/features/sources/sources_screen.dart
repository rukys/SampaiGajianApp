import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/route_paths.dart';
import '../../app/theme/game_scene.dart';
import '../../app/theme/game_theme_context.dart';
import '../../app/widgets/content_gate.dart';
import '../../app/widgets/dashed_divider.dart';
import '../../app/widgets/game_card.dart';
import '../../app/widgets/game_screen_frame.dart';
import '../../app/widgets/screen_header.dart';
import '../../core/content/reference_source.dart';
import '../../l10n/generated/app_localizations.dart';
import 'source_usage.dart';

class SourcesScreen extends StatelessWidget {
  const SourcesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    return ContentGate(
      builder: (context, content) {
        final bundle = content.bundle;
        final usage = sourceUsageFor(bundle, strings);
        final typography = context.gameTypography;
        final spacing = context.gameSpacing;
        return GameScreenFrame(
          scene: GameScene.day,
          header: ScreenHeader(
            title: strings.sourcesScreenTitle,
            backLabel: strings.backToMenuTooltip,
            onBack: () => context.go(RoutePaths.menu),
          ),
          children: [
            GameCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(strings.sourcesIntro, style: typography.bodyMedium),
                  SizedBox(height: spacing.small),
                  Text(strings.sourcesCityNote, style: typography.bodyMedium),
                  for (final source in bundle.sources) ...[
                    SizedBox(height: spacing.small),
                    const DashedDivider(),
                    SizedBox(height: spacing.small),
                    _SourceEntry(source: source, usedFor: usage[source.id] ?? const []),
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

class _SourceEntry extends StatelessWidget {
  const _SourceEntry({required this.source, required this.usedFor});

  final ReferenceSource source;
  final List<String> usedFor;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final typography = context.gameTypography;
    final colors = context.gameColors;
    final shapes = context.gameShapes;
    final spacing = context.gameSpacing;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          spacing: spacing.small,
          runSpacing: spacing.extraSmall,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(source.title, style: typography.titleMedium),
            if (source.isFiction)
              DecoratedBox(
                decoration: BoxDecoration(
                  color: colors.sand,
                  borderRadius: BorderRadius.circular(shapes.radiusSmall),
                  border: Border.all(color: colors.ink, width: shapes.outlineThin),
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: spacing.small),
                  child: Text(strings.sourceFictionTag, style: typography.labelMedium),
                ),
              ),
          ],
        ),
        Text(
          strings.sourcePublisherYear(source.publisher, '${source.year}'),
          style: typography.caption,
        ),
        if (source.note case final note?) Text(note, style: typography.bodyMedium),
        if (usedFor.isNotEmpty)
          Text(strings.sourceUsedFor(usedFor.join(', ')), style: typography.bodyMedium),
      ],
    );
  }
}
