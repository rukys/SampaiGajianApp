class RunRng {
  RunRng.fromState(int state) : _state = state & _uint32Mask;

  RunRng.fromSeed(int seed) : this.fromState(seed);

  static const _uint32Mask = 0xFFFFFFFF;
  static const _uint16Mask = 0xFFFF;
  static const _halfWordBits = 16;
  static const _uint32Range = 0x100000000;
  static const _mulberryIncrement = 0x6D2B79F5;
  static const _percentRange = 100;
  static const _firstMixShift = 15;
  static const _firstMixOddBits = 1;
  static const _secondMixShift = 7;
  static const _secondMixOddBits = 61;
  static const _finalMixShift = 14;

  int _state;

  int get state => _state;

  int nextUint32() {
    _state = (_state + _mulberryIncrement) & _uint32Mask;
    final firstMix = _multiplyUint32(
      _state ^ (_state >> _firstMixShift),
      _state | _firstMixOddBits,
    );
    final secondMixTerm = _multiplyUint32(
      firstMix ^ (firstMix >> _secondMixShift),
      firstMix | _secondMixOddBits,
    );
    final secondMix = (firstMix ^ ((firstMix + secondMixTerm) & _uint32Mask)) & _uint32Mask;
    return (secondMix ^ (secondMix >> _finalMixShift)) & _uint32Mask;
  }

  int nextIntBelow(int exclusiveBound) {
    if (exclusiveBound <= 0 || exclusiveBound > _uint32Range) {
      throw ArgumentError.value(exclusiveBound, 'exclusiveBound', 'must be in 1..2^32');
    }
    final unbiasedLimit = _uint32Range - (_uint32Range % exclusiveBound);
    while (true) {
      final candidate = nextUint32();
      if (candidate < unbiasedLimit) {
        return candidate % exclusiveBound;
      }
    }
  }

  int nextIntInRange({required int min, required int max}) {
    return min + nextIntBelow(max - min + 1);
  }

  bool rollPercent(int chancePercent) => nextIntBelow(_percentRange) < chancePercent;

  static int _multiplyUint32(int first, int second) {
    final firstHigh = (first >> _halfWordBits) & _uint16Mask;
    final firstLow = first & _uint16Mask;
    final secondHigh = (second >> _halfWordBits) & _uint16Mask;
    final secondLow = second & _uint16Mask;
    final crossTerms =
        ((firstHigh * secondLow + firstLow * secondHigh) & _uint16Mask) << _halfWordBits;
    return (firstLow * secondLow + crossTerms) & _uint32Mask;
  }
}

int dailyChallengeSeed({
  required int year,
  required int month,
  required int day,
  required int levelNumber,
}) {
  const yearShift = 10000;
  const monthShift = 100;
  const levelSpread = 31;
  final dateNumber = year * yearShift + month * monthShift + day;
  return RunRng.fromSeed(dateNumber * levelSpread + levelNumber).nextUint32();
}
