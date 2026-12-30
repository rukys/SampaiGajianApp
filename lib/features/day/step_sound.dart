import '../../core/content/content_bundle.dart';
import '../../core/content/ending_type.dart';
import '../../core/engine/run_log_entry.dart';
import '../../core/platform/sound_service.dart';
import 'coin_motion.dart';

GameSound? soundForStep(List<RunLogEntry> entries, ContentBundle content) {
  final ending = entries.whereType<RunEnded>().firstOrNull?.endingType;
  if (ending != null) {
    return switch (ending) {
      EndingType.secure || EndingType.gettingBy => GameSound.payday,
      EndingType.inDebt || EndingType.burnout || EndingType.estrangedFamily => GameSound.alert,
    };
  }
  if (entries.any((entry) => entry is GoalReached)) {
    return GameSound.goal;
  }
  if (entries.any(_isSetback)) {
    return GameSound.alert;
  }
  if (entries.any((entry) => entry is DebtRepaid)) {
    return GameSound.stamp;
  }
  if (involvesTemptation(entries, content)) {
    return null;
  }
  final walletChangeRupiah = walletChangeOf(entries);
  if (walletChangeRupiah != 0) {
    return walletChangeRupiah > 0 ? GameSound.coinIn : GameSound.coinOut;
  }
  return entries.any((entry) => entry is CardDrawn) ? GameSound.card : null;
}

int walletChangeOf(List<RunLogEntry> entries) {
  return entries.fold(
    0,
    (total, entry) =>
        total +
        switch (entry) {
          ChoiceMade(:final moneyDeltaRupiah) => moneyDeltaRupiah,
          RoutineFollowed(:final moneyDeltaRupiah) => moneyDeltaRupiah,
          DailyActionTaken(:final moneyDeltaRupiah) => moneyDeltaRupiah,
          GoalDeposited(:final amountRupiah) => -amountRupiah,
          GoalSavingsWithdrawn(:final amountRupiah) => amountRupiah,
          _ => 0,
        },
  );
}

bool _isSetback(RunLogEntry entry) {
  return switch (entry) {
    DebtPaymentMissed() || InvestmentCollapsed() => true,
    RoutineFollowed(:final isBroke) => isBroke,
    _ => false,
  };
}
