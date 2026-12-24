import 'package:sampai_gajian/core/rng/run_rng.dart';
import 'package:test/test.dart';

class _ReferenceSequence {
  const _ReferenceSequence({
    required this.seed,
    required this.firstValues,
    required this.sum,
    required this.xorFold,
    required this.lastValue,
  });

  final int seed;
  final List<int> firstValues;
  final int sum;
  final int xorFold;
  final int lastValue;
}

const _sequenceLength = 1000;

const _referenceSequences = [
  _ReferenceSequence(
    seed: 0,
    firstValues: [1144304738, 1416247, 958946056, 627933444, 2007157716],
    sum: 2147363616614,
    xorFold: 4256574932,
    lastValue: 1408654823,
  ),
  _ReferenceSequence(
    seed: 1,
    firstValues: [2693262067, 11749833, 2265367787, 4213581821, 4159151403],
    sum: 2112179451735,
    xorFold: 2673633487,
    lastValue: 531143739,
  ),
  _ReferenceSequence(
    seed: 42,
    firstValues: [2581720956, 1925393290, 3661312704, 2876485805, 750819978],
    sum: 2187297813114,
    xorFold: 1114019128,
    lastValue: 2759564329,
  ),
  _ReferenceSequence(
    seed: 20261224,
    firstValues: [4118811568, 2914687027, 2347550129, 254362818, 1560334296],
    sum: 2191957835756,
    xorFold: 1492050932,
    lastValue: 2514994510,
  ),
  _ReferenceSequence(
    seed: 4294967295,
    firstValues: [3850105811, 813802916, 3073704848, 4054706436, 3630262831],
    sum: 2170602557657,
    xorFold: 4004450717,
    lastValue: 1702224771,
  ),
];

List<int> _firstThousand(int seed) {
  final rng = RunRng.fromSeed(seed);
  return [for (var index = 0; index < _sequenceLength; index++) rng.nextUint32()];
}

void main() {
  group('RunRng.nextUint32', () {
    for (final reference in _referenceSequences) {
      test('matches the mulberry32 reference for seed ${reference.seed}', () {
        final values = _firstThousand(reference.seed);

        expect(values.take(reference.firstValues.length), reference.firstValues);
        expect(values.fold<int>(0, (total, value) => total + value), reference.sum);
        expect(values.fold<int>(0, (folded, value) => folded ^ value), reference.xorFold);
        expect(values.last, reference.lastValue);
      });
    }

    test('resumes the same sequence from a saved state', () {
      final original = RunRng.fromSeed(42);
      original.nextUint32();
      original.nextUint32();
      final resumed = RunRng.fromState(original.state);

      expect(resumed.nextUint32(), original.nextUint32());
    });
  });

  group('RunRng.nextIntBelow', () {
    test('stays inside the bound', () {
      final rng = RunRng.fromSeed(7);
      final values = [for (var index = 0; index < _sequenceLength; index++) rng.nextIntBelow(6)];

      expect(values.every((value) => value >= 0 && value < 6), isTrue);
      expect(values.toSet(), {0, 1, 2, 3, 4, 5});
    });

    test('rejects a bound of zero', () {
      expect(() => RunRng.fromSeed(1).nextIntBelow(0), throwsArgumentError);
    });

    test('gives the same values for the same seed', () {
      final first = RunRng.fromSeed(99);
      final second = RunRng.fromSeed(99);

      expect(
        [for (var index = 0; index < 50; index++) first.nextIntBelow(1000)],
        [for (var index = 0; index < 50; index++) second.nextIntBelow(1000)],
      );
    });
  });

  group('dailyChallengeSeed', () {
    test('is the same for the same date and level', () {
      expect(
        dailyChallengeSeed(year: 2026, month: 12, day: 24, levelNumber: 1),
        dailyChallengeSeed(year: 2026, month: 12, day: 24, levelNumber: 1),
      );
    });

    test('differs between levels on the same date', () {
      expect(
        dailyChallengeSeed(year: 2026, month: 12, day: 24, levelNumber: 1),
        isNot(dailyChallengeSeed(year: 2026, month: 12, day: 24, levelNumber: 2)),
      );
    });
  });
}
