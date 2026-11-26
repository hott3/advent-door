import 'package:flutter/foundation.dart';

/// Provides the effective Advent calendar date (Dec 1..25) and supports
/// debug-only date overrides when [kDebugMode] is true.
class AdventClock {
  AdventClock({
    DateTime Function()? nowProvider,
    this.defaultYear = 2026,
  }) : _nowProvider = nowProvider ?? DateTime.now;

  static const int minAdventDay = 1;
  static const int maxAdventDay = 25;

  final DateTime Function() _nowProvider;
  final int defaultYear;

  DateTime? _debugDate;

  /// The current debug override date, or `null` when not set or in release mode.
  DateTime? get debugDate => kDebugMode ? _debugDate : null;

  /// Maps [now] to an effective Advent date (Dec 1..25).
  ///
  /// - Dec 1..25: returns `DateTime(now.year, 12, now.day)`.
  /// - Outside Dec 1..25 (including Dec 26..31 and other months): returns
  ///   `DateTime(defaultYear, 12, now.day.clamp(1, 25))` (or `now.year` when
  ///   in December).
  DateTime effectiveAdventDate(DateTime now) {
    if (now.month == DateTime.december &&
        now.day >= minAdventDay &&
        now.day <= maxAdventDay) {
      return DateTime(now.year, DateTime.december, now.day);
    }

    final clampedDay = now.day.clamp(minAdventDay, maxAdventDay);
    final year = now.month == DateTime.december ? now.year : defaultYear;
    return DateTime(year, DateTime.december, clampedDay);
  }

  /// Returns the current effective Advent date, respecting [debugDate] in
  /// debug mode.
  DateTime currentEffectiveDate() {
    if (kDebugMode && _debugDate != null) {
      return effectiveAdventDate(_debugDate!);
    }
    return effectiveAdventDate(_nowProvider());
  }

  /// Sets a debug override date. No-op in release builds.
  void setDebugDate(DateTime date) {
    if (!kDebugMode) {
      return;
    }
    _debugDate = DateTime(date.year, date.month, date.day);
  }

  /// Clears any debug override date. No-op in release builds.
  void clearDebugDate() {
    if (!kDebugMode) {
      return;
    }
    _debugDate = null;
  }
}
