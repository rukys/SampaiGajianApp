import 'package:material_ui/material_ui.dart';

import '../theme/game_theme_context.dart';
import 'game_card.dart';
import 'ribbon_banner.dart';

class GameDialog extends StatelessWidget {
  const GameDialog({
    super.key,
    required this.title,
    required this.child,
    this.actions = const [],
    this.tone = RibbonTone.accent,
  });

  final String title;
  final Widget child;
  final List<Widget> actions;
  final RibbonTone tone;

  @override
  Widget build(BuildContext context) {
    final spacing = context.gameSpacing;
    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      insetPadding: EdgeInsets.all(spacing.medium),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: spacing.maxContentWidth),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: RibbonBanner(text: title, tone: tone),
              ),
              SizedBox(height: spacing.small),
              GameCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    child,
                    for (final action in actions) ...[
                      SizedBox(height: spacing.mediumSmall),
                      action,
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Future<T?> showGameDialog<T>(BuildContext context, {required WidgetBuilder builder}) {
  return showDialog<T>(context: context, barrierColor: context.gameColors.dimmer, builder: builder);
}
