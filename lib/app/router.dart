import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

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
      _placeholderRoute(RoutePaths.menu, (strings) => strings.menuScreenTitle),
      _placeholderRoute(RoutePaths.levelSelect, (strings) => strings.levelSelectScreenTitle),
      _placeholderRoute(RoutePaths.play, (strings) => strings.dayScreenTitle),
      _placeholderRoute(RoutePaths.endingGallery, (strings) => strings.endingGalleryScreenTitle),
      _placeholderRoute(RoutePaths.sources, (strings) => strings.sourcesScreenTitle),
      _placeholderRoute(RoutePaths.help, (strings) => strings.helpScreenTitle),
      _placeholderRoute(RoutePaths.settings, (strings) => strings.settingsScreenTitle),
      _placeholderRoute(RoutePaths.about, (strings) => strings.aboutScreenTitle),
      if (includeDebugRoutes)
        _placeholderRoute(RoutePaths.assetGallery, (strings) => strings.assetGalleryScreenTitle),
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
