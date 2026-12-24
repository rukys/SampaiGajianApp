import '../content/content_bundle.dart';

class LoadedContent {
  const LoadedContent({required this.bundle, required this.fingerprint});

  final ContentBundle bundle;
  final int fingerprint;
}
