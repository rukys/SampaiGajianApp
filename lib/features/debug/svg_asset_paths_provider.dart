import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/assets/svg_assets.dart';
import '../../core/session/session_providers.dart';

const _svgExtension = '.svg';

final svgAssetPathsProvider = FutureProvider<Map<String, List<String>>>((ref) async {
  final manifest = await AssetManifest.loadFromAssetBundle(ref.watch(assetBundleProvider));
  final paths =
      manifest
          .listAssets()
          .where((path) => path.startsWith(SvgAssets.rootPath) && path.endsWith(_svgExtension))
          .toList()
        ..sort();
  final pathsByFolder = <String, List<String>>{};
  for (final path in paths) {
    final folder = path.substring(SvgAssets.rootPath.length).split('/').first;
    pathsByFolder.putIfAbsent(folder, () => []).add(path);
  }
  return pathsByFolder;
});
