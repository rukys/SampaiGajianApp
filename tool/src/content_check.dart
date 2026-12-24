import 'dart:convert';
import 'dart:io';

import 'package:sampai_gajian/core/content/content_load_result.dart';
import 'package:sampai_gajian/core/content/content_loader.dart';
import 'package:sampai_gajian/core/content/content_problem.dart';
import 'package:sampai_gajian/core/content/content_validation_options.dart';
import 'package:sampai_gajian/core/content/content_validator.dart';

import 'content_directory.dart';

const defaultContentRootPath = 'assets/data';
const defaultSvgRootPath = 'assets/svg';
const contentLimitsPath = 'tool/content_limits.json';
const bannedTermsPath = 'tool/banned_terms.txt';

class ContentCheck {
  const ContentCheck({required this.isContentPresent, required this.problems});

  final bool isContentPresent;
  final List<ContentProblem> problems;

  bool get hasErrors => problems.any((problem) => problem.isError);
}

ContentCheck checkContentDirectory({
  required String contentRootPath,
  required String svgRootPath,
  required bool isReleaseBuild,
}) {
  final files = readContentDirectory(contentRootPath);
  if (files == null) {
    return const ContentCheck(isContentPresent: false, problems: []);
  }
  switch (loadContentBundle(files)) {
    case ContentLoadFailed(:final problems):
      return ContentCheck(isContentPresent: true, problems: problems);
    case ContentLoaded(:final bundle):
      final options = readValidationOptions(
        svgRootPath: svgRootPath,
        isReleaseBuild: isReleaseBuild,
      );
      return ContentCheck(isContentPresent: true, problems: validateContent(bundle, options));
  }
}

ContentValidationOptions readValidationOptions({
  required String svgRootPath,
  required bool isReleaseBuild,
}) {
  final limits = jsonDecode(File(contentLimitsPath).readAsStringSync()) as Map<String, Object?>;
  return ContentValidationOptions(
    maxAbsoluteStatEffect: limits['max_absolute_stat_effect'] as int,
    maxAbsoluteMoneyEffectRupiah: limits['max_absolute_money_effect_rupiah'] as int,
    bannedTerms: readBannedTerms(),
    existingIllustrations: svgNamesUnder(svgRootPath),
    isReleaseBuild: isReleaseBuild,
  );
}

List<String> readBannedTerms() {
  return [
    for (final line in File(bannedTermsPath).readAsLinesSync())
      if (line.trim().isNotEmpty) line.trim(),
  ];
}
