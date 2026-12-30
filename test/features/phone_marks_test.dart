import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sampai_gajian/app/widgets/entrance_motion.dart';
import 'package:sampai_gajian/app/widgets/marker_cross.dart';
import 'package:sampai_gajian/app/widgets/paid_debt_row.dart';
import 'package:sampai_gajian/core/content/temptation_type.dart';
import 'package:sampai_gajian/core/engine/run_log_entry.dart';
import 'package:sampai_gajian/core/session/active_run.dart';
import 'package:sampai_gajian/features/day/phone/calendar_app.dart';
import 'package:sampai_gajian/features/day/phone/day_phone.dart';
import 'package:sampai_gajian/features/day/phone/settled_debts.dart';

import '../app/widgets/component_harness.dart';
import '../core/test_content.dart';

const _today = 4;
const _paidRupiah = 1100000;

ActiveRun _runWithRepayment({int repaidDay = _today, int remainingInstallments = 0}) {
  return ActiveRun(
    seed: 1,
    state: testState(dayNumber: _today),
    logEntries: [
      const RunLogEntry.loanTaken(
        dayNumber: 1,
        debtNumber: 1,
        loanProductId: testLoanProductId,
        temptationType: TemptationType.legalOnlineLoan,
        principalRupiah: testLoanPrincipalRupiah,
        receivedRupiah: testLoanPrincipalRupiah,
      ),
      RunLogEntry.debtRepaid(
        dayNumber: repaidDay,
        debtNumber: 1,
        amountRupiah: _paidRupiah,
        remainingInstallments: remainingInstallments,
      ),
    ],
  );
}

Finder _inside<T>(Finder parent) => find.descendant(of: parent, matching: find.byType(T));

void main() {
  group('debtsSettledToday', () {
    final content = testBundle();

    test('lists a debt that was fully repaid today', () {
      expect(debtsSettledToday(_runWithRepayment(), content).single.amountRupiah, _paidRupiah);
    });

    test('leaves out older repayments and unfinished installments', () {
      expect(debtsSettledToday(_runWithRepayment(repaidDay: _today - 1), content), isEmpty);
      expect(debtsSettledToday(_runWithRepayment(remainingInstallments: 2), content), isEmpty);
    });
  });

  testWidgets('the paid stamp lands once and stays when the wallet is reopened', (tester) async {
    await pumpComponent(
      tester,
      DayPhone(
        run: _runWithRepayment(),
        content: testBundle(),
        isCovered: false,
        onAction: (action) {},
      ),
    );
    await tester.tap(find.bySemanticsLabel('Dompet'));
    await tester.pumpAndSettle();
    expect(find.text('LUNAS'), findsOneWidget);
    expect(find.text('Belum ada utang. Pertahankan.'), findsNothing);
    expect(_inside<EntranceMotion>(find.byType(PaidDebtRow)), findsOneWidget);

    await tester.tap(find.bySemanticsLabel('Kalender'));
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsLabel('Dompet'));
    await tester.pumpAndSettle();
    expect(find.text('LUNAS'), findsOneWidget);
    expect(_inside<EntranceMotion>(find.byType(PaidDebtRow)), findsNothing);
  });

  group('CalendarApp', () {
    testWidgets('crosses out passed days and announces them', (tester) async {
      await pumpComponent(
        tester,
        const CalendarApp(today: _today, daysPerRun: 30, dueDays: {2, 9}),
      );

      expect(find.bySemanticsLabel('Hari 1, sudah lewat'), findsOneWidget);
      expect(find.bySemanticsLabel('Hari 2, ada tagihan jatuh tempo'), findsOneWidget);
      expect(find.bySemanticsLabel('Hari 4, hari ini'), findsOneWidget);
      expect(find.bySemanticsLabel('Hari 5'), findsOneWidget);
      expect(find.byType(MarkerCross), findsNWidgets(3));
    });

    testWidgets('draws the newest cross only once a day', (tester) async {
      await pumpComponent(
        tester,
        DayPhone(
          run: ActiveRun(
            seed: 1,
            state: testState(dayNumber: _today),
            logEntries: const [],
          ),
          content: testBundle(),
          isCovered: false,
          onAction: (action) {},
        ),
      );
      await tester.tap(find.bySemanticsLabel('Kalender'));
      await tester.pump();
      expect(_inside<EntranceMotion>(find.byType(CalendarApp)), findsOneWidget);
      await tester.pumpAndSettle();

      await tester.tap(find.bySemanticsLabel('Dompet'));
      await tester.pumpAndSettle();
      await tester.tap(find.bySemanticsLabel('Kalender'));
      await tester.pump();
      expect(_inside<EntranceMotion>(find.byType(CalendarApp)), findsNothing);
      await tester.pumpAndSettle();
    });

    testWidgets('fills the whole width with seven days in a row', (tester) async {
      await pumpComponent(
        tester,
        const SizedBox(width: 320, child: CalendarApp(today: 1, daysPerRun: 30, dueDays: {})),
      );

      final firstDay = tester.getRect(find.bySemanticsLabel('Hari 1, hari ini'));
      final seventhDay = tester.getRect(find.bySemanticsLabel('Hari 7'));
      expect(seventhDay.top, firstDay.top);
      expect(seventhDay.right - firstDay.left, closeTo(320, DateTime.daysPerWeek));
    });
  });
}
