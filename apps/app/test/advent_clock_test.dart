import 'package:advent_door/models/advent_day_status.dart';
import 'package:advent_door/services/advent_clock.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('AdventClock.effectiveAdventDate', () {
    test('maps November 30 to December 25 of default year', () {
      final clock = AdventClock();
      final now = DateTime(2026, 11, 30);

      final result = clock.effectiveAdventDate(now);

      expect(result, DateTime(2026, 12, 25));
    });

    test('keeps December 1 as December 1', () {
      final clock = AdventClock();
      final now = DateTime(2026, 12, 1, 14, 30);

      final result = clock.effectiveAdventDate(now);

      expect(result, DateTime(2026, 12, 1));
    });

    test('keeps December 25 as December 25', () {
      final clock = AdventClock();
      final now = DateTime(2026, 12, 25, 23, 59);

      final result = clock.effectiveAdventDate(now);

      expect(result, DateTime(2026, 12, 25));
    });

    test('clamps December 26 to December 25', () {
      final clock = AdventClock();
      final now = DateTime(2026, 12, 26);

      final result = clock.effectiveAdventDate(now);

      expect(result, DateTime(2026, 12, 25));
    });

    test('maps January 1 to December 1 of default year', () {
      final clock = AdventClock();
      final now = DateTime(2027, 1, 1);

      final result = clock.effectiveAdventDate(now);

      expect(result, DateTime(2026, 12, 1));
    });

    test('clamps January 31 to December 25 of default year', () {
      final clock = AdventClock();
      final now = DateTime(2027, 1, 31);

      final result = clock.effectiveAdventDate(now);

      expect(result, DateTime(2026, 12, 25));
    });
  });

  group('AdventClock debug date override', () {
    test('uses debugDate when set in debug mode', () {
      final clock = AdventClock(nowProvider: () => DateTime(2026, 12, 1));
      clock.setDebugDate(DateTime(2026, 12, 10));

      final result = clock.currentEffectiveDate();

      expect(result, DateTime(2026, 12, 10));
    });

    test('reverts to nowProvider after clearDebugDate', () {
      final clock = AdventClock(nowProvider: () => DateTime(2026, 12, 3));
      clock.setDebugDate(DateTime(2026, 12, 15));
      clock.clearDebugDate();

      final result = clock.currentEffectiveDate();

      expect(result, DateTime(2026, 12, 3));
    });
  });

  group('resolveAdventDayStatus', () {
    test('returns todayUnopened when day equals today and not registered', () {
      const day = 5;
      const effectiveTodayDay = 5;

      final status = resolveAdventDayStatus(
        day: day,
        effectiveTodayDay: effectiveTodayDay,
        isRegistered: false,
      );

      expect(status, AdventDayStatus.todayUnopened);
    });

    test('returns todayRegistered when day equals today and registered', () {
      const day = 5;
      const effectiveTodayDay = 5;

      final status = resolveAdventDayStatus(
        day: day,
        effectiveTodayDay: effectiveTodayDay,
        isRegistered: true,
      );

      expect(status, AdventDayStatus.todayRegistered);
    });

    test('returns pastEmpty when day is before today and not registered', () {
      const day = 4;
      const effectiveTodayDay = 5;

      final status = resolveAdventDayStatus(
        day: day,
        effectiveTodayDay: effectiveTodayDay,
        isRegistered: false,
      );

      expect(status, AdventDayStatus.pastEmpty);
    });

    test('returns pastRegistered when day is before today and registered', () {
      const day = 4;
      const effectiveTodayDay = 5;

      final status = resolveAdventDayStatus(
        day: day,
        effectiveTodayDay: effectiveTodayDay,
        isRegistered: true,
      );

      expect(status, AdventDayStatus.pastRegistered);
    });

    test('returns futureLocked when day is after today', () {
      const day = 6;
      const effectiveTodayDay = 5;

      final status = resolveAdventDayStatus(
        day: day,
        effectiveTodayDay: effectiveTodayDay,
        isRegistered: false,
      );

      expect(status, AdventDayStatus.futureLocked);
    });
  });

  group('AdventDayStatusRules', () {
    test('allows editing for todayUnopened, todayRegistered, pastRegistered', () {
      const statuses = [
        AdventDayStatus.todayUnopened,
        AdventDayStatus.todayRegistered,
        AdventDayStatus.pastRegistered,
      ];

      final editableFlags = statuses.map((s) => s.isEditable).toList();

      expect(editableFlags, [true, true, true]);
    });

    test('forbids editing for pastEmpty and futureLocked', () {
      const statuses = [
        AdventDayStatus.pastEmpty,
        AdventDayStatus.futureLocked,
      ];

      final editableFlags = statuses.map((s) => s.isEditable).toList();

      expect(editableFlags, [false, false]);
    });

    test('allows deleting only for todayRegistered and pastRegistered', () {
      const statuses = AdventDayStatus.values;

      final deletableFlags = statuses.map((s) => s.isDeletable).toList();

      expect(deletableFlags, [false, true, false, true, false]);
    });
  });
}
