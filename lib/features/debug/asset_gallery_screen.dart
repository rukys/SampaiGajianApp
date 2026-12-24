import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/route_paths.dart';
import '../../app/theme/game_scene.dart';
import '../../app/theme/game_theme_context.dart';
import '../../app/widgets/game_card.dart';
import '../../app/widgets/game_screen_frame.dart';
import '../../app/widgets/ribbon_banner.dart';
import '../../app/widgets/screen_header.dart';
import '../../l10n/generated/app_localizations.dart';
import 'component_showcase.dart';
import 'scene_swatches.dart';
import 'svg_asset_gallery.dart';

class AssetGalleryScreen extends StatelessWidget {
  const AssetGalleryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    return GameScreenFrame(
      scene: GameScene.day,
      header: ScreenHeader(
        title: strings.assetGalleryScreenTitle,
        backLabel: strings.menuButton,
        onBack: () => context.go(RoutePaths.menu),
      ),
      children: [
        GameCard(
          child: Text(strings.debugStyleSheetNotice, style: context.gameTypography.bodyMedium),
        ),
        _SectionTitle(strings.debugAssetsSection),
        const SvgAssetGallery(),
        _SectionTitle(strings.debugScenesSection),
        const SceneSwatches(),
        _SectionTitle(strings.debugComponentsSection),
        const ComponentShowcase(),
      ],
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Center(child: RibbonBanner(text: text));
}
