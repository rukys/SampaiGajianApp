import 'package:material_ui/material_ui.dart';

import '../theme/game_theme_context.dart';
import 'text_size_check.dart';

class ButtonPair extends StatelessWidget {
  const ButtonPair({super.key, required this.first, required this.second});

  final Widget first;
  final Widget second;

  @override
  Widget build(BuildContext context) {
    final spacing = context.gameSpacing;
    if (isTextTooLargeForRow(context)) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          first,
          SizedBox(height: spacing.small),
          second,
        ],
      );
    }
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(child: first),
          SizedBox(width: spacing.small),
          Expanded(child: second),
        ],
      ),
    );
  }
}
