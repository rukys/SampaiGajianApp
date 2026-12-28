import 'package:sampai_gajian/core/content/content_bundle.dart';
import 'package:sampai_gajian/core/content/content_load_result.dart';
import 'package:sampai_gajian/core/content/content_loader.dart';

import '../../tool/src/content_directory.dart';

ContentBundle bundleFromDirectory(String contentRootPath) {
  final files = readContentDirectory(contentRootPath);
  if (files == null) {
    throw StateError('content directory $contentRootPath is missing');
  }
  return switch (loadContentBundle(files)) {
    ContentLoaded(:final bundle) => bundle,
    ContentLoadFailed(:final problems) => throw StateError(
      problems.map((problem) => problem.describe()).join('\n'),
    ),
  };
}
