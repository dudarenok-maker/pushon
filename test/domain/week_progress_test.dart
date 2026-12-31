import 'package:flutter_test/flutter_test.dart';
import 'package:pushon/domain/week_progress.dart';

void main() {
  test('mid-week: remaining is the gap and the bar is part-filled', () {
    final p = weekProgress(logged: 150, weeklyTarget: 500);
    expect(p.remaining, 350);
    expect(p.fraction, closeTo(0.3, 1e-9));
    expect(p.met, isFalse);
  });

  test('exactly on target counts as met with nothing left', () {
    final p = weekProgress(logged: 500, weeklyTarget: 500);
    expect(p.remaining, 0);
    expect(p.fraction, 1.0);
    expect(p.met, isTrue);
  });

  test('overshooting never reports negative remaining or a bar past full', () {
    final p = weekProgress(logged: 800, weeklyTarget: 500);
    expect(p.remaining, 0);
    expect(p.fraction, 1.0);
    expect(p.met, isTrue);
  });

  test('nothing logged yet leaves the whole target to go', () {
    final p = weekProgress(logged: 0, weeklyTarget: 500);
    expect(p.remaining, 500);
    expect(p.fraction, 0.0);
    expect(p.met, isFalse);
  });

  test('no plan yet (target 0) is not "met" and never divides by zero', () {
    final p = weekProgress(logged: 0, weeklyTarget: 0);
    expect(p.fraction, 0.0);
    expect(p.remaining, 0);
    expect(p.met, isFalse);
  });
}
