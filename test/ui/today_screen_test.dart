import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pushon/domain/dates.dart';
import 'package:pushon/domain/distribution.dart';
import 'package:pushon/ui/theme.dart';
import 'harness.dart';

// The harness week is Sat 2026-07-11 (weekStart Mon 07-06); the peak (Saturday)
// target is seeded per week, so derive it rather than hard-coding a number.
final _peak = distributeWeek(
    weeklyTarget: 500, easyDay: 1, peakDay: 5,
    weekSeed: const LocalDate(2026, 7, 6).epochDay ~/ 7)[5];

/// Scrolls Today's ListView until [finder] is on screen.
///
/// The test viewport is 600px tall — far shorter than any real phone — so the
/// Log button and the set list sit below the fold here even though they're
/// comfortably visible on a device. Off-screen ListView children aren't built
/// at all, so `ensureVisible` can't help: the widget has to be scrolled into
/// existence first.
Future<void> scrollTo(WidgetTester tester, Finder finder) async {
  await tester.scrollUntilVisible(finder, 120, scrollable: find.byType(Scrollable).first);
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('logging via the wheel updates ring total, best set, and list', (tester) async {
    await pumpApp(tester);
    expect(find.text('0 / $_peak'), findsOneWidget); // Saturday = peak day
    await scrollTo(tester, find.text('Log'));
    await tester.tap(find.text('Log'));
    await tester.pumpAndSettle();
    // wheel defaults to 20 -> confirm
    await tester.tap(find.text('Add'));
    await tester.pumpAndSettle();
    expect(find.text('20 / $_peak'), findsOneWidget);
    expect(find.textContaining('Best set: 20'), findsOneWidget);
  });

  testWidgets('a finished day turns the dial green', (tester) async {
    final (_, repo) = await pumpApp(tester);
    await repo.logSet(
        date: const LocalDate(2026, 7, 11), count: _peak, now: DateTime(2026, 7, 11, 8));
    await tester.pumpAndSettle();
    expect(find.text('$_peak / $_peak'), findsOneWidget);
    // Green, never coral: completion must not read as an alert.
    final total = tester.widget<Text>(find.text('$_peak / $_peak'));
    expect(total.style?.color, kSuccess);
  });

  testWidgets('sets can be deleted from the list', (tester) async {
    final (_, repo) = await pumpApp(tester);
    await repo.logSet(date: const LocalDate(2026, 7, 11), count: 25, now: DateTime(2026, 7, 11, 8));
    await tester.pumpAndSettle();
    expect(find.text('25 / $_peak'), findsOneWidget);
    await scrollTo(tester, find.text('25 reps')); // sits below the fold
    await tester.longPress(find.text('25 reps'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();
    expect(find.text('0 / $_peak'), findsOneWidget);
  });

  testWidgets('on-track line shows when behind for the week', (tester) async {
    await pumpApp(tester);
    expect(find.textContaining('to stay on track'), findsOneWidget);
  });

  testWidgets('tapping the dial opens the wheel, same as the Log button', (tester) async {
    await pumpApp(tester);
    await tester.tap(find.text('0 / $_peak')); // the dial itself
    await tester.pumpAndSettle();
    expect(find.text('How many?'), findsOneWidget);
    await tester.tap(find.text('Add'));
    await tester.pumpAndSettle();
    expect(find.text('20 / $_peak'), findsOneWidget);
  });

  testWidgets('weekly progress shows the week total and what is left', (tester) async {
    final (_, repo) = await pumpApp(tester);
    expect(find.text('0 / 500'), findsOneWidget); // week bar, weekly target 500
    expect(find.text('500 to go this week'), findsOneWidget);
    await repo.logSet(date: const LocalDate(2026, 7, 11), count: 120, now: DateTime(2026, 7, 11, 8));
    await tester.pumpAndSettle();
    expect(find.text('120 / 500'), findsOneWidget);
    expect(find.text('380 to go this week'), findsOneWidget);
  });

  testWidgets('weekly progress celebrates once the weekly target is met', (tester) async {
    final (_, repo) = await pumpApp(tester);
    await repo.logSet(date: const LocalDate(2026, 7, 11), count: 500, now: DateTime(2026, 7, 11, 8));
    await tester.pumpAndSettle();
    expect(find.text('Weekly goal reached 🎉'), findsOneWidget);
    expect(find.textContaining('to go this week'), findsNothing);
  });

  testWidgets('on-track line hides once the weekly target is met', (tester) async {
    final (_, repo) = await pumpApp(tester);
    // Log the whole 500 weekly target in one set — nothing left to catch up on.
    await repo.logSet(date: const LocalDate(2026, 7, 11), count: 500, now: DateTime(2026, 7, 11, 8));
    await tester.pumpAndSettle();
    expect(find.textContaining('to stay on track'), findsNothing);
  });
}
