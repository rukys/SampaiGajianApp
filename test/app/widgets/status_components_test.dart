import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sampai_gajian/app/theme/game_colors.dart';
import 'package:sampai_gajian/app/widgets/credit_score_meter.dart';
import 'package:sampai_gajian/app/widgets/debt_row.dart';
import 'package:sampai_gajian/app/widgets/level_node.dart';
import 'package:sampai_gajian/app/widgets/ribbon_banner.dart';
import 'package:sampai_gajian/app/widgets/star_row.dart';
import 'package:sampai_gajian/app/widgets/stat_bar.dart';
import 'package:sampai_gajian/app/widgets/temptation_ad.dart';

import 'component_harness.dart';

void main() {
  testWidgets('a stat bar is read out as a value out of the maximum', (tester) async {
    await pumpComponent(
      tester,
      StatBar(
        label: 'Tenaga',
        value: 70,
        maxValue: 100,
        fillColor: GameColors.standard.energyBarFill,
      ),
    );

    expect(find.bySemanticsLabel('Tenaga 70 dari 100'), findsOneWidget);
  });

  testWidgets('a ribbon shows capitals but is read with the original text', (tester) async {
    await pumpComponent(tester, const RibbonBanner(text: 'Hari 3/30 · Pagi'));

    expect(find.text('HARI 3/30 · PAGI'), findsNWidgets(2));
    expect(find.bySemanticsLabel('Hari 3/30 · Pagi'), findsOneWidget);
  });

  testWidgets('a star row is read as filled stars out of three', (tester) async {
    await pumpComponent(tester, const StarRow(filledCount: 2));

    expect(find.bySemanticsLabel('2 dari 3 bintang'), findsOneWidget);
  });

  testWidgets('a locked level node hides its number but can still be tapped for the hint', (
    tester,
  ) async {
    var pressCount = 0;
    await pumpComponent(
      tester,
      LevelNode(
        levelNumber: 3,
        state: LevelNodeState.locked,
        semanticLabel: 'Level 3, terkunci',
        onPressed: () => pressCount++,
      ),
    );

    await tester.tap(find.bySemanticsLabel('Level 3, terkunci'));

    expect(pressCount, 1);
    expect(find.text('3'), findsNothing);
  });

  testWidgets('an overdue debt shows a text tag, not only a color', (tester) async {
    await pumpComponent(
      tester,
      const DebtRow(
        lenderName: 'Cair Kilat',
        remainingAmount: 'Rp1.060.000',
        interestText: 'Bunga Rp20.000 per hari',
        dueText: 'Jatuh tempo hari 5',
        isOverdue: true,
      ),
    );

    expect(find.text('Terlambat'), findsOneWidget);
  });

  testWidgets('the credit score meter always shows its label', (tester) async {
    await pumpComponent(
      tester,
      const CreditScoreMeter(score: 2, worstScore: 5, label: '2: Dalam perhatian'),
    );

    expect(find.text('2: Dalam perhatian'), findsOneWidget);
    expect(find.text('5'), findsOneWidget);
  });

  testWidgets('a temptation ad is labeled as an ad', (tester) async {
    await pumpComponent(tester, const TemptationAd(child: Text('Cair 5 menit tanpa syarat.')));

    expect(find.text('Iklan'), findsOneWidget);
  });
}
