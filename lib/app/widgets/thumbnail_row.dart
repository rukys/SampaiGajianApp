import 'package:material_ui/material_ui.dart';

import '../theme/game_theme_context.dart';
import 'framed_illustration.dart';
import 'text_size_check.dart';

class ThumbnailRow extends StatelessWidget {
  const ThumbnailRow({super.key, required this.illustration, required this.child});

  final String? illustration;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final spacing = context.gameSpacing;
    final illustration = this.illustration;
    if (illustration == null) {
      return child;
    }
    final thumbnail = SizedBox(
      width: context.gameSizes.goalThumbnailWidth,
      child: FramedIllustration(
        illustration: illustration,
        aspectRatio: context.gameSizes.eventIllustrationAspect,
      ),
    );
    if (isTextTooLargeForRow(context)) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Align(alignment: Alignment.centerLeft, child: thumbnail),
          SizedBox(height: spacing.small),
          child,
        ],
      );
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        thumbnail,
        SizedBox(width: spacing.mediumSmall),
        Expanded(child: child),
      ],
    );
  }
}
