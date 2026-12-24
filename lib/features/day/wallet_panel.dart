import 'package:material_ui/material_ui.dart';

import '../../app/formatting/rupiah_format.dart';
import '../../app/theme/game_theme_context.dart';
import '../../app/widgets/simple_card.dart';
import '../../core/content/content_bundle.dart';
import '../../core/engine/game_state.dart';
import '../../l10n/generated/app_localizations.dart';

class WalletPanel extends StatelessWidget {
  const WalletPanel({super.key, required this.state, required this.content});

  final GameState state;
  final ContentBundle content;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final typography = context.gameTypography;
    final creditScore = state.stats.creditScore;
    return SimpleCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(strings.walletTitle, style: typography.titleMedium),
          if (creditScore != null)
            Text(
              strings.creditScoreLine(creditScore, content.creditScoreRules.worstScore),
              style: typography.bodyMedium,
            ),
          for (final debt in state.debtLedger.debts)
            Text(
              debt.isOverdueOn(state.dayNumber)
                  ? strings.debtOverdueLine(
                      debt.lenderName,
                      formatRupiah(debt.outstandingRupiah),
                      debt.dueDay,
                    )
                  : strings.debtLine(
                      debt.lenderName,
                      formatRupiah(debt.outstandingRupiah),
                      debt.dueDay,
                    ),
              style: typography.bodyMedium,
            ),
        ],
      ),
    );
  }
}
