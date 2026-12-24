import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../features/day/exit_confirmation.dart';
import '../features/debug/asset_gallery_screen.dart';
import '../features/day/play_screen.dart';
import '../features/level_select/level_select_screen.dart';
import '../features/menu/menu_screen.dart';
import '../l10n/generated/app_localizations.dart';
import 'route_paths.dart';
import 'route_placeholder_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final router = buildAppRouter(includeDebugRoutes: kDebugMode);
  ref.onDispose(router.dispose);
  return router;
});

GoRouter buildAppRouter({required bool includeDebugRoutes}) {
  return GoRouter(
    initialLocation: RoutePaths.menu,
    routes: [
      GoRoute(path: RoutePaths.menu, builder: (context, state) => const MenuScreen()),
      GoRoute(path: RoutePaths.levelSelect, builder: (context, state) => const LevelSelectScreen()),
      GoRoute(
        path: RoutePaths.play,
        builder: (context, state) => const PlayScreen(),
        onExit: (context, state) => confirmLeavingRun(context),
      ),
      _placeholderRoute(RoutePaths.endingGallery, (strings) => strings.endingGalleryScreenTitle),
      _placeholderRoute(RoutePaths.sources, (strings) => strings.sourcesScreenTitle),
      _placeholderRoute(RoutePaths.help, (strings) => strings.helpScreenTitle),
      _placeholderRoute(RoutePaths.settings, (strings) => strings.settingsScreenTitle),
      _placeholderRoute(RoutePaths.about, (strings) => strings.aboutScreenTitle),
      if (includeDebugRoutes)
        GoRoute(
          path: RoutePaths.assetGallery,
          builder: (context, state) => const AssetGalleryScreen(),
        ),
    ],
  );
}

GoRoute _placeholderRoute(String path, String Function(AppLocalizations strings) titleOf) {
  return GoRoute(
    path: path,
    builder: (context, state) =>
        RoutePlaceholderScreen(title: titleOf(AppLocalizations.of(context))),
  );
}
