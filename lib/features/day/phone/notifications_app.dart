import 'package:material_ui/material_ui.dart';

import '../../../app/formatting/rupiah_format.dart';
import '../../../app/theme/game_theme_context.dart';
import '../../../app/widgets/card_tag.dart';
import '../../../app/widgets/drop_in.dart';
import '../../../app/widgets/game_card.dart';
import '../../../app/widgets/temptation_ad.dart';
import '../../../core/content/content_bundle.dart';
import '../../../core/engine/run_log_entry.dart';
import '../../../core/session/active_run.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../advertised_temptation.dart';

sealed class DayNotification {
  const DayNotification();
}

final class BillNotification extends DayNotification {
  const BillNotification(this.text);

  final String text;
}

final class AdNotification extends DayNotification {
  const AdNotification(this.text);

  final String text;
}

final class LoanOfferNotification extends DayNotification {
  const LoanOfferNotification(this.text);

  final String text;
}

List<DayNotification> todayNotifications(
  ActiveRun run,
  ContentBundle content,
  AppLocalizations strings,
) {
  return [
    ..._billNotifications(run, strings),
    for (final entry in run.logEntries.whereType<CardDrawn>())
      if (entry.dayNumber == run.state.dayNumber) ?_offerOrNull(entry, content),
  ];
}

String? firstBillTextOrNull(ActiveRun run, AppLocalizations strings) {
  return _billNotifications(run, strings).firstOrNull?.text;
}

List<BillNotification> _billNotifications(ActiveRun run, AppLocalizations strings) {
  final today = run.state.dayNumber;
  final tomorrow = today + 1;
  return [
    for (final debt in run.state.debtLedger.debts)
      if (debt.isOverdueOn(today))
        BillNotification(
          strings.billOverdue(debt.lenderName, formatRupiah(debt.amountDueRupiah), debt.dueDay),
        )
      else if (debt.dueDay == today)
        BillNotification(strings.billDueToday(debt.lenderName, formatRupiah(debt.amountDueRupiah)))
      else if (debt.dueDay == tomorrow)
        BillNotification(
          strings.billDueTomorrow(debt.lenderName, formatRupiah(debt.amountDueRupiah)),
        ),
  ];
}

DayNotification? _offerOrNull(CardDrawn entry, ContentBundle content) {
  final card = content.eventCardOrNull(entry.eventId);
  if (card == null) {
    return null;
  }
  if (isLegalLoanOffer(card, content)) {
    return LoanOfferNotification(card.text);
  }
  return isAdvertisedTemptation(card, content) ? AdNotification(card.text) : null;
}

class NotificationsApp extends StatelessWidget {
  const NotificationsApp({super.key, required this.notifications});

  final List<DayNotification> notifications;

  @override
  Widget build(BuildContext context) {
    final typography = context.gameTypography;
    final spacing = context.gameSpacing;
    if (notifications.isEmpty) {
      return Text(
        AppLocalizations.of(context).notificationsEmpty,
        style: typography.bodyMedium,
        textAlign: TextAlign.center,
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final (index, notification) in notifications.indexed) ...[
          if (index > 0) SizedBox(height: spacing.small),
          DropIn(
            order: index,
            child: switch (notification) {
              BillNotification(:final text) => GameCard(
                color: context.gameColors.sheet,
                child: Text(text, style: typography.bodyMedium),
              ),
              LoanOfferNotification(:final text) => GameCard(
                color: context.gameColors.sheet,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    CardTag(text: AppLocalizations.of(context).loanOfferLabel),
                    SizedBox(height: spacing.small),
                    Text(text, style: typography.bodyMedium),
                  ],
                ),
              ),
              AdNotification(:final text) => TemptationAd(
                child: Text(text, style: typography.bodyMedium),
              ),
            },
          ),
        ],
      ],
    );
  }
}
