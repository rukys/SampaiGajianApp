import 'package:flutter_test/flutter_test.dart';
import 'package:sampai_gajian/app/widgets/activity_row.dart';
import 'package:sampai_gajian/app/widgets/stamp_label.dart';
import 'package:sampai_gajian/core/content/content_ids.dart';
import 'package:sampai_gajian/core/content/day_phase.dart';
import 'package:sampai_gajian/core/engine/game_state.dart';
import 'package:sampai_gajian/core/engine/player_action.dart';
import 'package:sampai_gajian/core/engine/player_stats.dart';
import 'package:sampai_gajian/core/engine/run_log_entry.dart';
import 'package:sampai_gajian/core/engine/scheduled_follow_up.dart';
import 'package:sampai_gajian/core/platform/sound_service.dart';
import 'package:sampai_gajian/core/session/active_run.dart';
import 'package:sampai_gajian/features/day/phone/calendar_app.dart';
import 'package:sampai_gajian/features/day/phone/day_phone.dart';
import 'package:sampai_gajian/features/day/phone/upcoming_plans.dart';
import 'package:sampai_gajian/features/day/step_sound.dart';

import '../../tool/src/content_check.dart';
import '../app/widgets/component_harness.dart';
import '../tool/directory_bundle.dart';

const _savedRupiah = 100000;
const _levelNumber = 1;
const _savingsActionId = DailyActionId('fill_piggy_bank');

GameState _state({int moneyRupiah = 1500000}) {
  return GameState(
    levelId: const LevelId('level_1'),
    dayNumber: 4,
    phase: DayPhase.morning,
    stats: PlayerStats(moneyRupiah: moneyRupiah, energy: 60, mood: 60, relationships: 60),
    salaryRupiah: 2796417,
    rngState: 1,
  );
}

void main() {
  final content = bundleFromDirectory(defaultContentRootPath);

  Future<List<PlayerAction>> pumpPhone(WidgetTester tester, GameState state) async {
    final requestedActions = <PlayerAction>[];
    await pumpComponent(
      tester,
      DayPhone(
        run: ActiveRun(seed: 1, state: state, logEntries: const []),
        content: content,
        isCovered: false,
        onAction: requestedActions.add,
      ),
    );
    return requestedActions;
  }

  testWidgets('the phone opens on the plan with one action waiting', (tester) async {
    final requestedActions = await pumpPhone(tester, _state());
    expect(find.bySemanticsLabel('Rencana, 1 baru'), findsOneWidget);
    expect(find.text('Sepatu futsal'), findsOneWidget);
    await tester.ensureVisible(find.text('Isi celengan'));
    await tester.tap(find.text('Isi celengan'));
    expect(requestedActions, [const PlayerAction.dailyActionSelected(actionId: _savingsActionId)]);
  });

  testWidgets('a used action hides the choices and clears the badge', (tester) async {
    await pumpPhone(tester, _state().copyWith(lastDailyActionDay: 4));
    expect(find.byType(ActivityRow), findsNothing);
    expect(find.bySemanticsLabel('Rencana'), findsOneWidget);
    expect(find.text('Sudah dipilih. Besok bisa pilih lagi.'), findsOneWidget);
  });

  testWidgets('actions that cost too much stay visible but locked', (tester) async {
    final requestedActions = await pumpPhone(tester, _state(moneyRupiah: 5000));
    expect(find.text('Uangmu belum cukup.'), findsWidgets);
    await tester.ensureVisible(find.text('Isi celengan'));
    await tester.tap(find.text('Isi celengan'));
    expect(requestedActions, isEmpty);
  });

  testWidgets('savings can be taken back and a reached goal is stamped', (tester) async {
    final requestedActions = await pumpPhone(
      tester,
      _state().copyWith(goalSavingsRupiah: _savedRupiah),
    );
    final withdrawButton = find.bySemanticsLabel('Ambil lagi Rp100.000');
    await tester.ensureVisible(withdrawButton);
    await tester.tap(withdrawButton);
    expect(requestedActions, [const PlayerAction.goalSavingsWithdrawalRequested()]);

    final goalCount = content.goalsOf(_levelNumber).length;
    await pumpPhone(tester, _state().copyWith(reachedGoalCount: goalCount));
    expect(find.byType(StampLabel), findsOneWidget);
    expect(find.text('Isi celengan'), findsNothing);
  });

  testWidgets('the next wish opens after the first one is reached', (tester) async {
    await pumpPhone(tester, _state().copyWith(reachedGoalCount: 1));
    expect(find.text('Keinginan berikutnya'), findsOneWidget);
    expect(find.text('Kelas menyeduh kopi'), findsOneWidget);
    expect(find.byType(StampLabel), findsNothing);
    expect(find.text('Isi celengan'), findsOneWidget);
  });

  testWidgets('the calendar announces a coming event', (tester) async {
    await pumpComponent(
      tester,
      const CalendarApp(
        today: 4,
        daysPerRun: 30,
        dueDays: {},
        upcomingPlans: [(day: 12, note: 'Toko tutup renovasi')],
      ),
    );
    expect(find.bySemanticsLabel('Hari 12, ada acara'), findsOneWidget);
    expect(find.text('Hari 12: Toko tutup renovasi'), findsOneWidget);
  });

  test('only follow-ups with a calendar note are announced', () {
    final state = _state().copyWith(
      scheduledFollowUps: const [
        ScheduledFollowUp(eventId: EventId('store_closed'), dueDay: 12),
        ScheduledFollowUp(eventId: EventId('empty_shelves'), dueDay: 9),
      ],
    );
    expect(upcomingPlans(state, content), [(day: 12, note: 'Toko tutup renovasi')]);
  });

  group('soundForStep', () {
    test('stays silent for loans and bets', () {
      expect(
        soundForStep(const [
          RunLogEntry.betSettled(
            dayNumber: 4,
            offerId: GamblingOfferId('slot'),
            stakeRupiah: 50000,
            payoutRupiah: 100000,
          ),
        ], content),
        isNull,
      );
    });

    test('follows the direction of the money', () {
      expect(
        soundForStep(const [RunLogEntry.goalDeposited(dayNumber: 4, amountRupiah: 50000)], content),
        GameSound.coinOut,
      );
      expect(
        soundForStep(const [
          RunLogEntry.goalSavingsWithdrawn(
            dayNumber: 4,
            phase: DayPhase.morning,
            amountRupiah: 50000,
          ),
        ], content),
        GameSound.coinIn,
      );
    });
  });
}
