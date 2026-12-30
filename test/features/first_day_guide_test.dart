import 'package:flutter_test/flutter_test.dart';
import 'package:sampai_gajian/features/day/first_day_guide.dart';

import '../app/test_app.dart';
import '../core/memory_key_value_store.dart';
import 'play_flow_steps.dart';

void main() {
  final guide = find.byType(FirstDayGuide);

  Future<MemoryKeyValueStore> openGuide(WidgetTester tester) async {
    final store = MemoryKeyValueStore();
    await pumpTestApp(tester, store: store);
    await startLevelOne(tester);
    expect(guide, findsNothing);
    await playUntil(tester, guide);
    expect(guide, findsOneWidget);
    return store;
  }

  Future<void> tapLabel(WidgetTester tester, String label) async {
    await tester.ensureVisible(find.bySemanticsLabel(label));
    await tester.tap(find.bySemanticsLabel(label));
    await tester.pumpAndSettle();
  }

  testWidgets('the guide waits for the first card and closes after its last step', (tester) async {
    await openGuide(tester);
    for (final title in ['Petunjuk 1 dari 4', 'Petunjuk 2 dari 4', 'Petunjuk 3 dari 4']) {
      expect(find.text(title), findsOneWidget);
      await tapLabel(tester, 'Lanjut');
    }
    expect(find.text('Petunjuk 4 dari 4'), findsOneWidget);
    expect(find.bySemanticsLabel('Lewati'), findsNothing);
    await tapLabel(tester, 'Mulai main');
    expect(guide, findsNothing);
  });

  testWidgets('a skipped guide stays away in a later run', (tester) async {
    final store = await openGuide(tester);
    await tapLabel(tester, 'Lewati');
    expect(guide, findsNothing);
    expect(store.values.values.join(), contains('"has_seen_guide":true'));
  });
}
