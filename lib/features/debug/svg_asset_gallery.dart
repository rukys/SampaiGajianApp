import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/theme/game_colors.dart';
import '../../app/theme/game_theme_context.dart';
import '../../app/widgets/game_card.dart';
import '../../app/widgets/game_svg.dart';
import '../../l10n/generated/app_localizations.dart';
import 'svg_asset_paths_provider.dart';

class SvgAssetGallery extends ConsumerWidget {
  const SvgAssetGallery({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = AppLocalizations.of(context);
    final pathsByFolder = ref.watch(svgAssetPathsProvider).value;
    if (pathsByFolder == null) {
      return GameCard(child: Text(strings.loadingLabel));
    }
    if (pathsByFolder.isEmpty) {
      return GameCard(child: Text(strings.debugAssetsEmpty));
    }
    final spacing = context.gameSpacing;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final MapEntry(key: folder, value: paths) in pathsByFolder.entries)
          Padding(
            padding: EdgeInsets.only(bottom: spacing.gapBetweenCards),
            child: GameCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(folder, style: context.gameTypography.titleMedium),
                  for (final path in paths) _AssetPreview(path: path),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

class _AssetPreview extends StatelessWidget {
  const _AssetPreview({required this.path});

  final String path;

  static const _previewHeight = 120.0;

  @override
  Widget build(BuildContext context) {
    final colors = context.gameColors;
    final spacing = context.gameSpacing;
    final backgrounds = <Color>[colors.card, colors.sceneDay, colors.sceneNight];
    return Padding(
      padding: EdgeInsets.only(top: spacing.mediumSmall),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              for (final (index, background) in backgrounds.indexed) ...[
                if (index > 0) SizedBox(width: spacing.extraSmall),
                Expanded(
                  child: _PreviewTile(path: path, background: background, colors: colors),
                ),
              ],
            ],
          ),
          SizedBox(height: spacing.extraSmall),
          Text(path.split('/').last, style: context.gameTypography.caption),
        ],
      ),
    );
  }
}

class _PreviewTile extends StatelessWidget {
  const _PreviewTile({required this.path, required this.background, required this.colors});

  final String path;
  final Color background;
  final GameColors colors;

  @override
  Widget build(BuildContext context) {
    final shapes = context.gameShapes;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(shapes.radiusSmall),
        border: Border.all(color: colors.ink, width: shapes.outlineThin),
      ),
      child: Padding(
        padding: EdgeInsets.all(context.gameSpacing.small),
        child: GameSvg(
          assetPath: path,
          size: const Size.fromHeight(_AssetPreview._previewHeight),
          currentColor: colors.primary,
        ),
      ),
    );
  }
}
