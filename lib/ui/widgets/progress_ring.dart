import 'dart:math';

import 'package:flutter/material.dart';

import '../theme.dart';

class ProgressRing extends StatelessWidget {
  const ProgressRing({
    super.key,
    required this.logged,
    required this.target,
    this.size = 180,
    this.onTap,
  });
  final int logged;
  final int target;
  final double size;

  /// Tapping the dial starts logging, same as the Log button — the ring is the
  /// thing you're looking at, so it's the thing you reach for.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final done = target > 0 && logged >= target;
    return Semantics(
      button: onTap != null,
      label: 'Logged $logged of $target reps today',
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: SizedBox(
          width: size,
          height: size,
          child: CustomPaint(
            painter: _RingPainter(
              target == 0 ? 0 : (logged / target).clamp(0, 1).toDouble(),
              done ? kSuccess : kCoral,
            ),
            // No tick here: at this size the full green ring and green total
            // already say "done" on their own — the icon just added noise.
            child: Center(
              child: Text('$logged / $target',
                  style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.w800,
                      color: done ? kSuccess : kInk)),
            ),
          ),
        ),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  _RingPainter(this.fraction, this.arcColor);
  final double fraction;
  final Color arcColor;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = size.width / 2 - 10;
    final track = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 14
      ..strokeCap = StrokeCap.round
      ..color = kInk.withValues(alpha: 0.10);
    final arc = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 14
      ..strokeCap = StrokeCap.round
      ..color = arcColor;
    canvas.drawCircle(center, radius, track);
    canvas.drawArc(Rect.fromCircle(center: center, radius: radius), -pi / 2,
        2 * pi * fraction, false, arc);
  }

  @override
  bool shouldRepaint(_RingPainter old) =>
      old.fraction != fraction || old.arcColor != arcColor;
}
