class ContentValidationOptions {
  const ContentValidationOptions({
    required this.maxAbsoluteStatEffect,
    required this.maxAbsoluteMoneyEffectRupiah,
    this.bannedTerms = const [],
    this.existingIllustrations,
    this.isReleaseBuild = false,
  });

  final int maxAbsoluteStatEffect;
  final int maxAbsoluteMoneyEffectRupiah;
  final List<String> bannedTerms;
  final Set<String>? existingIllustrations;
  final bool isReleaseBuild;
}
