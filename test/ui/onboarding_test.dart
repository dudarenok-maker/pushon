import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:pushon/data/notification_scheduler.dart';
import 'package:pushon/domain/dates.dart';
import 'package:pushon/domain/notification_planner.dart';
import 'package:pushon/state/providers.dart';
import 'harness.dart';

/// Holds the permission prompt open until the test answers it.
class _PromptingScheduler implements NotificationScheduler {
  final answer = Completer<void>();
  var asks = 0;
  final applied = <List<PlannedNotification>>[];
  @override
  Future<void> init({required void Function() onTap}) async {}
  @override
  Future<void> requestPermission() {
    asks++;
    return answer.future;
  }
  @override
  Future<void> applyPlan(List<PlannedNotification> plan) async => applied.add(plan);
}

void main() {
  testWidgets('completing onboarding writes settings and the current week plan', (tester) async {
    final (_, repo) = await pumpApp(tester, onboarded: false);
    expect(find.text('The push-up habit that sticks.'), findsOneWidget);
    await tester.tap(find.text('Start'));
    await settleUntil(tester, find.text('Log'));
    final s = await readFuture(tester, () => repo.getSettings());
    expect(s.installDate, const LocalDate(2026, 7, 11));
    expect(s.weeklyTarget, 500);
    final plan = await readFuture(tester, () => repo.getWeekPlan(const LocalDate(2026, 7, 6)));
    expect(plan, isNotNull, reason: 'the one pre-Monday plan write');
    expect(find.text('Log'), findsOneWidget, reason: 'landed on Today');
  });

  testWidgets('permission is answered before onboarding closes or reminders are scheduled',
      (tester) async {
    final fake = _PromptingScheduler();
    await pumpApp(tester,
        onboarded: false, extraOverrides: [schedulerProvider.overrideWithValue(fake)]);
    await tester.tap(find.text('Start'));
    await settleUntil(tester, find.text('Log'), rounds: 20);
    expect(fake.asks, 1);
    expect(find.text('Start'), findsOneWidget, reason: 'still on onboarding while asking');
    expect(fake.applied, isEmpty, reason: 'nothing scheduled before the answer');

    fake.answer.complete();
    await settleUntil(tester, find.text('Log'));
    await settle(tester);
    expect(find.text('Start'), findsNothing, reason: 'onboarding closed');
    expect(fake.applied.last, isNotEmpty, reason: 'first-day reminders scheduled');
  });
}
