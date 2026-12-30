import 'package:sampai_gajian/app/theme/game_motion.dart';
import 'package:sampai_gajian/features/menu/city/driving_angkot.dart';
import 'package:test/test.dart';

void main() {
  const roadUnits = 360.0;
  final positions = [
    for (var second = 0; second < 60; second++)
      angkotLeftAt(second.toDouble(), roadUnits: roadUnits),
  ];

  test('the angkot starts on the visible road', () {
    expect(positions.first, inInclusiveRange(0, roadUnits - angkotUnits));
  });

  test('the angkot drives to the right and comes back from the left edge', () {
    final jumps = [
      for (var index = 1; index < positions.length; index++)
        if (positions[index] < positions[index - 1]) index,
    ];
    expect(jumps.length, greaterThanOrEqualTo(3));
    for (final index in jumps) {
      expect(positions[index - 1], greaterThanOrEqualTo(roadUnits));
      expect(positions[index], lessThan(-angkotUnits + GameMotion.angkotUnitsPerSecond));
    }
  });
}
