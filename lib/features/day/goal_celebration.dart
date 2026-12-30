import 'package:material_ui/material_ui.dart';

import '../../app/theme/game_theme_context.dart';
import '../../app/widgets/chunky_button.dart';
import '../../app/widgets/framed_illustration.dart';
import '../../app/widgets/game_dialog.dart';
import '../../core/content/personal_goal.dart';
import '../../l10n/generated/app_localizations.dart';
import '../ending/coin_rain.dart';

const _celebrationCoinCount = 14;

Future<void> showGoalCelebration(BuildContext context, PersonalGoal goal) {
  return showGameDialog<void>(context, builder: (dialogContext) => _GoalCelebration(goal: goal));
}

class _GoalCelebration extends StatelessWidget {
  const _GoalCelebration({required this.goal});

  final PersonalGoal goal;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final spacing = context.gameSpacing;
    final typography = context.gameTypography;
    final illustration = goal.illustration;
    return Stack(
      children: [
        GameDialog(
          title: strings.goalReachedTitle,
          actions: [
            ChunkyButton(
              label: strings.goalReachedButton,
              variant: ChunkyButtonVariant.primary,
              onPressed: () => Navigator.of(context).pop(),
            ),
          ],
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (illustration != null) ...[
                FramedIllustration(
                  illustration: illustration,
                  aspectRatio: context.gameSizes.eventIllustrationAspect,
                ),
                SizedBox(height: spacing.mediumSmall),
              ],
              Text(goal.title, style: typography.titleLarge, textAlign: TextAlign.center),
              SizedBox(height: spacing.extraSmall),
              Text(goal.reachedText, style: typography.bodyLarge, textAlign: TextAlign.center),
            ],
          ),
        ),
        const Positioned.fill(child: CoinRain(coinCount: _celebrationCoinCount)),
      ],
    );
  }
}
