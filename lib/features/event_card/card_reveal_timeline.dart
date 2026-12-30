import '../../app/theme/game_motion.dart';
import '../../app/widgets/staged_reveal.dart';

class CardRevealTimeline {
  const CardRevealTimeline({required this.characterCount, required this.choiceCount});

  final int characterCount;
  final int choiceCount;

  Duration get _typing {
    final unhurried = GameMotion.cardTypingPerCharacter * characterCount;
    return unhurried < GameMotion.cardTypingLongest ? unhurried : GameMotion.cardTypingLongest;
  }

  Duration get _typingEnd => GameMotion.cardPicturePop + _typing;

  Duration get total {
    return _typingEnd + GameMotion.cardChoiceGap * (choiceCount - 1) + GameMotion.cardChoiceRise;
  }

  double pictureShareAt(double progress) {
    return _shareOf(progress, start: Duration.zero, length: GameMotion.cardPicturePop);
  }

  int typedCharactersAt(double progress) {
    final share = _shareOf(progress, start: GameMotion.cardPicturePop, length: _typing);
    return (share * characterCount).round();
  }

  double choiceShareAt(double progress, int choiceIndex) {
    return _shareOf(
      progress,
      start: _typingEnd + GameMotion.cardChoiceGap * choiceIndex,
      length: GameMotion.cardChoiceRise,
    );
  }

  double _shareOf(double progress, {required Duration start, required Duration length}) {
    return stageShare(progress, total: total, start: start, length: length);
  }
}
