import 'package:backat/models/window_type.dart';
import 'package:backat/services/reset_calculator.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:timezone/data/latest_all.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

void main() {
  setUpAll(() {
    tz_data.initializeTimeZones();
  });

  group('ResetCalculator.predictResetUtc', () {
    test('fromFirstMessage anchors to firstMessageAtUtc when provided', () {
      final firstMsg = DateTime.utc(2026, 5, 10, 10, 0);
      final exhausted = DateTime.utc(2026, 5, 10, 12, 30);

      final result = ResetCalculator.predictResetUtc(
        windowType: WindowType.fromFirstMessage,
        exhaustedAtUtc: exhausted,
        firstMessageAtUtc: firstMsg,
        windowDuration: const Duration(hours: 5),
      );

      expect(result, DateTime.utc(2026, 5, 10, 15, 0));
      expect(result.isUtc, isTrue);
    });

    test('fromFirstMessage advances window if firstMessage + duration already passed', () {
      final firstMsg = DateTime.utc(2026, 5, 10, 8, 0);
      final exhausted = DateTime.utc(2026, 5, 10, 14, 0);

      final result = ResetCalculator.predictResetUtc(
        windowType: WindowType.fromFirstMessage,
        exhaustedAtUtc: exhausted,
        firstMessageAtUtc: firstMsg,
        windowDuration: const Duration(hours: 5),
      );

      expect(result, DateTime.utc(2026, 5, 10, 18, 0));
    });

    test('fromExhaustion adds duration from exhaustedAtUtc', () {
      final exhausted = DateTime.utc(2026, 5, 10, 12, 15);
      final result = ResetCalculator.predictResetUtc(
        windowType: WindowType.fromExhaustion,
        exhaustedAtUtc: exhausted,
        windowDuration: const Duration(hours: 24),
      );

      expect(result, DateTime.utc(2026, 5, 11, 12, 15));
    });

    test('custom adds custom duration from exhaustedAtUtc', () {
      final exhausted = DateTime.utc(2026, 5, 10, 12, 0);
      final result = ResetCalculator.predictResetUtc(
        windowType: WindowType.custom,
        exhaustedAtUtc: exhausted,
        windowDuration: const Duration(minutes: 90),
      );

      expect(result, DateTime.utc(2026, 5, 10, 13, 30));
    });

    test('fixedDaily picks same UTC day if target time is still ahead', () {
      final exhausted = DateTime.utc(2026, 5, 10, 18, 0);
      final result = ResetCalculator.predictResetUtc(
        windowType: WindowType.fixedDaily,
        exhaustedAtUtc: exhausted,
        windowDuration: const Duration(hours: 24),
        fixedHourUtc: 20,
        fixedMinuteUtc: 30,
      );

      expect(result, DateTime.utc(2026, 5, 10, 20, 30));
    });

    test('fixedDaily rolls to next UTC day if target time already passed', () {
      final exhausted = DateTime.utc(2026, 5, 10, 21, 0);
      final result = ResetCalculator.predictResetUtc(
        windowType: WindowType.fixedDaily,
        exhaustedAtUtc: exhausted,
        windowDuration: const Duration(hours: 24),
        fixedHourUtc: 0,
        fixedMinuteUtc: 0,
      );

      expect(result, DateTime.utc(2026, 5, 11, 0, 0));
    });

    test('weekly picks next occurrence of target weekday', () {
      // 2026-05-10 is Sunday (weekday = 7)
      final exhausted = DateTime.utc(2026, 5, 10, 10, 0);
      final result = ResetCalculator.predictResetUtc(
        windowType: WindowType.weekly,
        exhaustedAtUtc: exhausted,
        windowDuration: const Duration(days: 7),
        fixedWeekday: DateTime.wednesday, // 3
        fixedHourUtc: 9,
        fixedMinuteUtc: 0,
      );

      expect(result, DateTime.utc(2026, 5, 13, 9, 0));
    });

    test('monthlyCredits clamps day 31 to Feb 28 in non-leap year', () {
      final exhausted = DateTime.utc(2026, 1, 31, 12, 0);
      final result = ResetCalculator.predictResetUtc(
        windowType: WindowType.monthlyCredits,
        exhaustedAtUtc: exhausted,
        windowDuration: const Duration(days: 30),
        fixedDayOfMonth: 31,
        fixedHourUtc: 0,
        fixedMinuteUtc: 0,
      );

      expect(result, DateTime.utc(2026, 2, 28, 0, 0));
    });
  });

  group('ResetCalculator.computeRestOfDayTimetable (DST & Timezones)', () {
    test('handles DST spring-forward 23-hour day in America/New_York', () {
      // 2026-03-08 is US DST spring-forward (2:00 AM -> 3:00 AM, UTC-5 -> UTC-4)
      final ny = tz.getLocation('America/New_York');
      // 01:00 EST = 06:00 UTC
      final anchorUtc = DateTime.utc(2026, 3, 8, 6, 0);

      final slots = ResetCalculator.computeRestOfDayTimetable(
        windowType: WindowType.fromFirstMessage,
        anchorResetUtc: anchorUtc,
        windowDuration: const Duration(hours: 5),
        location: ny,
      );

      // Midnight next day (2026-03-09 00:00 EDT) = 2026-03-09 04:00 UTC (22 hours after 06:00 UTC)
      // Slots starting before 04:00 UTC:
      // 06:00Z, 11:00Z, 16:00Z, 21:00Z, 02:00Z (next day UTC, still 10:00 PM EDT)
      expect(slots.length, 5);
      expect(slots.first.isNextReset, isTrue);
      expect(slots.last.windowStartUtc, DateTime.utc(2026, 3, 9, 2, 0));
    });

    test('handles DST fall-back 25-hour day in America/New_York', () {
      // 2026-11-01 is US DST fall-back (2:00 AM -> 1:00 AM, UTC-4 -> UTC-5)
      final ny = tz.getLocation('America/New_York');
      // 00:00 EDT = 2026-11-01 04:00 UTC
      final anchorUtc = DateTime.utc(2026, 11, 1, 4, 0);

      final slots = ResetCalculator.computeRestOfDayTimetable(
        windowType: WindowType.fromExhaustion,
        anchorResetUtc: anchorUtc,
        windowDuration: const Duration(hours: 5),
        location: ny,
      );

      // Midnight next day (2026-11-02 00:00 EST) = 2026-11-02 05:00 UTC (25 hours total!)
      // Slots: 04:00Z, 09:00Z, 14:00Z, 19:00Z, 00:00Z (next day UTC, 7:00 PM EST)
      expect(slots.length, 5);
      expect(slots.last.windowStartUtc, DateTime.utc(2026, 11, 2, 0, 0));
    });

    test('returns empty timetable for weekly and monthlyCredits', () {
      final slots = ResetCalculator.computeRestOfDayTimetable(
        windowType: WindowType.weekly,
        anchorResetUtc: DateTime.utc(2026, 5, 10, 12, 0),
        windowDuration: const Duration(days: 7),
      );
      expect(slots, isEmpty);
    });
  });
}
