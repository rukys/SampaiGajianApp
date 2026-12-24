import 'package:sampai_gajian/core/content/content_ids.dart';
import 'package:sampai_gajian/core/content/event_category.dart';
import 'package:sampai_gajian/core/content/fixed_expense.dart';
import 'package:sampai_gajian/core/engine/run_start.dart';
import 'package:test/test.dart';

import '../test_content.dart';

RunStartFailure? _failureOf(RunStartResult result) {
  return switch (result) {
    RunStarted() => null,
    RunStartFailed(:final reason) => reason,
  };
}

void main() {
  test('a complete level starts on day 1 in the morning', () {
    final result = startRun(content: testBundle(), levelId: testLevelId, seed: 1);
    expect(_failureOf(result), isNull);
  });

  test('an unknown level cannot start', () {
    final result = startRun(content: testBundle(), levelId: const LevelId('nope'), seed: 1);
    expect(_failureOf(result), RunStartFailure.levelNotFound);
  });

  test('a level without official salary data cannot start', () {
    final content = testBundle(level: testLevel(salaryRupiah: null));
    final result = startRun(content: content, levelId: testLevelId, seed: 1);
    expect(_failureOf(result), RunStartFailure.missingOfficialData);
  });

  test('a fixed expense without official data blocks the start', () {
    final content = testBundle(
      level: testLevel(
        fixedExpenses: const [
          FixedExpense(
            id: 'rent',
            label: 'Kos',
            category: EventCategory.housing,
            amountRupiah: null,
            amountSourceId: SourceId.pendingOfficialData,
          ),
        ],
      ),
    );
    final result = startRun(content: content, levelId: testLevelId, seed: 1);
    expect(_failureOf(result), RunStartFailure.missingOfficialData);
  });

  test('a loan product without a rate blocks the start', () {
    final content = testBundle(loanProducts: [testLoanProduct(interestRatePerMillionPerDay: null)]);
    final result = startRun(content: content, levelId: testLevelId, seed: 1);
    expect(_failureOf(result), RunStartFailure.missingOfficialData);
  });
}
