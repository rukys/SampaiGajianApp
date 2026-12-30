import 'package:material_ui/material_ui.dart';

import '../../app/theme/game_theme_context.dart';
import '../../app/widgets/stamp_label.dart';
import '../../app/widgets/thumbnail_row.dart';
import '../../core/content/personal_goal.dart';
import '../../l10n/generated/app_localizations.dart';

class GoalOutcome extends StatelessWidget {
  const GoalOutcome({super.key, required this.goal, required this.isReached});

  final PersonalGoal goal;
  final bool isReached;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final spacing = context.gameSpacing;
    final typography = context.gameTypography;
    return ThumbnailRow(
      illustration: goal.illustration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(strings.planGoalTitle, style: typography.labelMedium),
          Text(isReached ? goal.reachedText : goal.missedText, style: typography.bodyMedium),
          if (isReached) ...[
            SizedBox(height: spacing.small),
            StampLabel(text: strings.planGoalReachedStamp),
          ],
        ],
      ),
    );
  }
}
