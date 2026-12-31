import 'package:flutter/material.dart';

import '../../domain/week_progress.dart';
import '../theme.dart';

/// The week at a glance: how much of the weekly target is banked and how much
/// is left. The per-day strip answers "how did each day go"; this answers
/// "where am I for the week", which is otherwise invisible until Sunday.
class WeekProgressBar extends StatelessWidget {
  const WeekProgressBar({super.key, required this.progress});

  final WeekProgress progress;

  @override
  Widget build(BuildContext context) {
    final met = progress.met;
    final fill = met ? kSuccess : kCoral;
    final text = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Text('This week', style: text.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
            const Spacer(),
            Text('${progress.logged} / ${progress.target}',
                style: text.titleSmall?.copyWith(fontWeight: FontWeight.w800, color: fill)),
          ],
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(6),
          child: Stack(children: [
            Container(height: 10, color: kInk.withValues(alpha: 0.10)),
            FractionallySizedBox(
              widthFactor: progress.fraction,
              child: Container(height: 10, color: fill),
            ),
          ]),
        ),
        const SizedBox(height: 6),
        Text(
          met
              ? 'Weekly goal reached 🎉'
              : '${progress.remaining} to go this week',
          style: text.bodySmall?.copyWith(
              fontWeight: FontWeight.w600,
              color: met ? kSuccess : kInk.withValues(alpha: 0.7)),
        ),
      ],
    );
  }
}
