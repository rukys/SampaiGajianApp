import 'package:flutter/foundation.dart';
import 'package:share_plus/share_plus.dart';

enum ShareOutcome { shared, dismissed, downloaded }

abstract interface class ImageSharer {
  Future<ShareOutcome> sharePng({
    required Uint8List bytes,
    required String fileName,
    required String message,
  });
}

class PlatformImageSharer implements ImageSharer {
  const PlatformImageSharer();

  static const _pngMimeType = 'image/png';

  @override
  Future<ShareOutcome> sharePng({
    required Uint8List bytes,
    required String fileName,
    required String message,
  }) async {
    Future<ShareResult> share({required bool allowsDownload}) {
      return SharePlus.instance.share(
        ShareParams(
          files: [XFile.fromData(bytes, mimeType: _pngMimeType)],
          fileNameOverrides: [fileName],
          text: message,
          downloadFallbackEnabled: allowsDownload,
        ),
      );
    }

    try {
      return _outcomeOf(await share(allowsDownload: false), otherwise: ShareOutcome.shared);
    } on Exception {
      if (!kIsWeb) {
        rethrow;
      }
      return _outcomeOf(await share(allowsDownload: true), otherwise: ShareOutcome.downloaded);
    }
  }

  ShareOutcome _outcomeOf(ShareResult result, {required ShareOutcome otherwise}) {
    return result.status == ShareResultStatus.dismissed ? ShareOutcome.dismissed : otherwise;
  }
}
