import 'package:flutter/material.dart';

const kSunshine = Color(0xFFFFD23F);
const kInk = Color(0xFF1B2A4A);
const kCoral = Color(0xFFFF5A36);
const kCream = Color(0xFFFFFDF4);

/// Completion green. Colour carries meaning here and the two never overlap:
/// **coral = effort in progress** (an arc filling as you log), **green = goal
/// achieved**. Coral reads as warning/alert, so it must never be the reward
/// state — a finished day, a finished week, and an earned badge are green.
const kSuccess = Color(0xFF2E9E5B);

/// Max width for screen bodies. Phones are narrower than this, so it only
/// bites on tablets, foldables, and desktop — keeping content (and full-width
/// buttons) a comfortable width instead of stretching edge-to-edge.
const kContentMaxWidth = 500.0;

/// Minimum text scale. Material's default body size (14sp) reads small on a
/// phone held at arm's length mid-set, so the app raises the *floor* rather
/// than hardcoding bigger sizes per widget.
///
/// This is a floor, not an override: it clamps the scaler the OS hands us, so
/// a user who has set system text larger than this still gets their own,
/// bigger size. Accessibility settings keep working; only the too-small end is
/// cut off.
const kMinTextScale = 1.15;

/// Wraps a [MaterialApp] child so every descendant — screens, dialogs and
/// bottom sheets alike — sees the clamped scaler. Pass as `MaterialApp.builder`.
Widget applyTypeFloor(BuildContext context, Widget? child) {
  final mq = MediaQuery.of(context);
  return MediaQuery(
    data: mq.copyWith(textScaler: mq.textScaler.clamp(minScaleFactor: kMinTextScale)),
    child: child ?? const SizedBox.shrink(),
  );
}

ThemeData buildTheme() {
  final scheme = ColorScheme.fromSeed(
    seedColor: kCoral,
    primary: kInk,
    secondary: kCoral,
    surface: kCream,
  );
  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    scaffoldBackgroundColor: kCream,
    appBarTheme: const AppBarTheme(
      backgroundColor: kSunshine, foregroundColor: kInk, elevation: 0, centerTitle: false,
      titleTextStyle: TextStyle(color: kInk, fontSize: 22, fontWeight: FontWeight.w800),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: kCream,
      indicatorColor: kSunshine,
      iconTheme: WidgetStateProperty.all(const IconThemeData(color: kInk)),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(backgroundColor: kCoral, foregroundColor: Colors.white),
    ),
  );
}
