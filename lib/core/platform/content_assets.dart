import 'package:flutter/services.dart';

import '../content/content_files.dart';

const contentAssetRootPath = 'assets/data/';
const _jsonExtension = '.json';

Future<ContentFiles> readContentAssets(AssetBundle bundle) async {
  final manifest = await AssetManifest.loadFromAssetBundle(bundle);
  final assetPaths = manifest.listAssets().toSet();
  final eventsPrefix = '$contentAssetRootPath${ContentFiles.eventsDirectory}/';
  final eventPaths =
      assetPaths
          .where((path) => path.startsWith(eventsPrefix) && path.endsWith(_jsonExtension))
          .toList()
        ..sort();
  Future<String?> readOptional(String relativePath) async {
    final assetPath = '$contentAssetRootPath$relativePath';
    return assetPaths.contains(assetPath) ? bundle.loadString(assetPath) : null;
  }

  return ContentFiles(
    levelsJson: await bundle.loadString('$contentAssetRootPath${ContentFiles.levelsPath}'),
    endingsJson: await bundle.loadString('$contentAssetRootPath${ContentFiles.endingsPath}'),
    temptationsJson: await bundle.loadString(
      '$contentAssetRootPath${ContentFiles.temptationsPath}',
    ),
    sourcesJson: await bundle.loadString('$contentAssetRootPath${ContentFiles.sourcesPath}'),
    cityJson: await readOptional(ContentFiles.cityPath),
    helpJson: await readOptional(ContentFiles.helpPath),
    plansJson: await readOptional(ContentFiles.plansPath),
    eventJsonByPath: {
      for (final path in eventPaths)
        path.substring(contentAssetRootPath.length): await bundle.loadString(path),
    },
  );
}
