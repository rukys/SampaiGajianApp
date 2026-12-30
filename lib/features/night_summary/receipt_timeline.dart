import '../../app/theme/game_motion.dart';
import '../../app/widgets/staged_reveal.dart';

class ReceiptTimeline {
  const ReceiptTimeline({required this.lineCount});

  final int lineCount;

  Duration get _lineGap {
    final evenGap = lineCount == 0 ? Duration.zero : GameMotion.receiptLinesLongest ~/ lineCount;
    return evenGap < GameMotion.receiptLineGap ? evenGap : GameMotion.receiptLineGap;
  }

  Duration get _countingStart => GameMotion.receiptDelay + _lineGap * lineCount;

  Duration get _billsStart => _countingStart + GameMotion.moneyCount;

  Duration get total => _billsStart + GameMotion.receiptLine;

  double lineShareAt(double progress, int lineIndex) {
    return stageShare(
      progress,
      total: total,
      start: GameMotion.receiptDelay + _lineGap * lineIndex,
      length: GameMotion.receiptLine,
    );
  }

  double countShareAt(double progress) {
    return stageShare(progress, total: total, start: _countingStart, length: GameMotion.moneyCount);
  }

  double billsShareAt(double progress) {
    return stageShare(progress, total: total, start: _billsStart, length: GameMotion.receiptLine);
  }
}
