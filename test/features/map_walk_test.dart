import 'package:sampai_gajian/features/level_select/map_walk.dart';
import 'package:test/test.dart';

void main() {
  const goingUp = (fromLevel: 1, toLevel: 3, portrait: 'characters/test');
  const goingDown = (fromLevel: 3, toLevel: 1, portrait: 'characters/test');
  const shortWalk = (fromLevel: 2, toLevel: 3, portrait: 'characters/test');

  test('a walk uses only the roads between its two levels', () {
    expect([isOnWalk(goingUp, 1), isOnWalk(goingUp, 2)], [true, true]);
    expect([isOnWalk(shortWalk, 1), isOnWalk(shortWalk, 2)], [false, true]);
    expect([isOnWalk(goingDown, 1), isOnWalk(goingDown, 2)], [true, true]);
  });

  test('roads are walked one after the other in walking order', () {
    expect(walkIntervalFor(goingUp, 1), (start: 0.0, end: 0.5));
    expect(walkIntervalFor(goingUp, 2), (start: 0.5, end: 1.0));
    expect(walkIntervalFor(goingDown, 2), (start: 0.0, end: 0.5));
    expect(walkIntervalFor(goingDown, 1), (start: 0.5, end: 1.0));
    expect(walkIntervalFor(shortWalk, 2), (start: 0.0, end: 1.0));
  });
}
