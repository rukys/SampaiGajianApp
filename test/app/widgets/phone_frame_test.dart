import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sampai_gajian/app/widgets/phone_app_tab.dart';
import 'package:sampai_gajian/app/widgets/phone_frame.dart';

import 'component_harness.dart';

const _apps = [
  PhoneAppTab(label: 'Chat', icon: SizedBox()),
  PhoneAppTab(label: 'Notifikasi', icon: SizedBox(), badgeCount: 2),
];

void main() {
  group('PhoneFrame', () {
    testWidgets('tapping an app selects it', (tester) async {
      int? selectedIndex;
      await pumpComponent(
        tester,
        PhoneFrame(
          apps: _apps,
          selectedIndex: 0,
          onAppSelected: (index) => selectedIndex = index,
          child: const Text('Isi'),
        ),
      );

      await tester.tap(find.bySemanticsLabel('Notifikasi, 2 baru'));

      expect(selectedIndex, 1);
    });

    testWidgets('an app with news shows its badge count', (tester) async {
      await pumpComponent(
        tester,
        PhoneFrame(
          apps: _apps,
          selectedIndex: 0,
          onAppSelected: (index) {},
          child: const Text('Isi'),
        ),
      );

      expect(find.text('2'), findsOneWidget);
      expect(find.text('Isi'), findsOneWidget);
    });
  });
}
