import '../content/gambling_offer.dart';
import '../rng/run_rng.dart';
import 'run_log_entry.dart';

class BetSettlement {
  const BetSettlement({
    required this.netRupiah,
    required this.betRngState,
    this.logEntries = const [],
  });

  final int netRupiah;
  final int betRngState;
  final List<RunLogEntry> logEntries;
}

BetSettlement settleBet({
  required GamblingOffer offer,
  required int betRngState,
  required int dayNumber,
}) {
  final rng = RunRng.fromState(betRngState);
  final payoutRupiah = rng.rollPercent(offer.winChancePercent) ? offer.payoutRupiah : 0;
  return BetSettlement(
    netRupiah: payoutRupiah - offer.stakeRupiah,
    betRngState: rng.state,
    logEntries: [
      RunLogEntry.betSettled(
        dayNumber: dayNumber,
        offerId: offer.id,
        stakeRupiah: offer.stakeRupiah,
        payoutRupiah: payoutRupiah,
      ),
    ],
  );
}
