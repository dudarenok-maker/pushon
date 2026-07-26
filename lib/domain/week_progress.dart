/// Week-to-date progress against the weekly target.
///
/// Purely derived from logged sets and the stored plan's weekly target — like
/// every other stat, nothing here is persisted. This answers the two questions
/// the per-day view can't: how much of the week is done, and how much is left.
class WeekProgress {
  const WeekProgress({
    required this.logged,
    required this.target,
    required this.remaining,
    required this.fraction,
  });

  /// Reps logged so far this week.
  final int logged;

  /// The week's target (0 when there's no plan yet).
  final int target;

  /// Reps still to go. Never negative — overshooting reads as 0 left.
  final int remaining;

  /// [logged] / [target], clamped to 0–1 for drawing. 0 when there's no target.
  final double fraction;

  /// Whether the weekly target has been reached.
  bool get met => target > 0 && logged >= target;
}

WeekProgress weekProgress({required int logged, required int weeklyTarget}) {
  final remaining = weeklyTarget - logged;
  return WeekProgress(
    logged: logged,
    target: weeklyTarget,
    remaining: remaining < 0 ? 0 : remaining,
    fraction: weeklyTarget <= 0 ? 0 : (logged / weeklyTarget).clamp(0.0, 1.0),
  );
}
