import 'package:timezone/timezone.dart' as tz;

import '../models/service_account.dart';
import '../models/timetable_slot.dart';
import '../models/window_type.dart';

/// Deterministic, UTC-first reset time & rest-of-day timetable calculator.
class ResetCalculator {
  const ResetCalculator._();

  /// Predicts the next reset timestamp in UTC.
  ///
  /// For [WindowType.fromFirstMessage], [firstMessageAtUtc] is used as the
  /// anchor when provided; otherwise [exhaustedAtUtc] is used as a fallback.
  static DateTime predictResetUtc({
    required WindowType windowType,
    required DateTime exhaustedAtUtc,
    required Duration windowDuration,
    DateTime? firstMessageAtUtc,
    int? fixedHourUtc,
    int? fixedMinuteUtc,
    int? fixedWeekday,
    int? fixedDayOfMonth,
  }) {
    final exhausted = exhaustedAtUtc.toUtc();
    final safeDuration =
        windowDuration.inMinutes > 0 ? windowDuration : const Duration(hours: 5);

    switch (windowType) {
      case WindowType.fromFirstMessage:
        final anchor = (firstMessageAtUtc ?? exhausted).toUtc();
        var candidate = anchor.add(safeDuration);
        while (!candidate.isAfter(exhausted)) {
          candidate = candidate.add(safeDuration);
        }
        return candidate;

      case WindowType.fromExhaustion:
      case WindowType.custom:
        return exhausted.add(safeDuration);

      case WindowType.fixedDaily:
        final hour = (fixedHourUtc ?? 0).clamp(0, 23);
        final minute = (fixedMinuteUtc ?? 0).clamp(0, 59);
        var candidate = DateTime.utc(
          exhausted.year,
          exhausted.month,
          exhausted.day,
          hour,
          minute,
        );
        if (!candidate.isAfter(exhausted)) {
          candidate = candidate.add(const Duration(days: 1));
        }
        return candidate;

      case WindowType.weekly:
        final hour = (fixedHourUtc ?? 0).clamp(0, 23);
        final minute = (fixedMinuteUtc ?? 0).clamp(0, 59);
        final targetWeekday =
            (fixedWeekday ?? exhausted.weekday).clamp(1, 7);
        var daysAhead = (targetWeekday - exhausted.weekday) % 7;
        var candidate = DateTime.utc(
          exhausted.year,
          exhausted.month,
          exhausted.day + daysAhead,
          hour,
          minute,
        );
        if (!candidate.isAfter(exhausted)) {
          candidate = candidate.add(const Duration(days: 7));
        }
        return candidate;

      case WindowType.monthlyCredits:
        final hour = (fixedHourUtc ?? 0).clamp(0, 23);
        final minute = (fixedMinuteUtc ?? 0).clamp(0, 59);
        final targetDay = (fixedDayOfMonth ?? 1).clamp(1, 31);
        var candidate = _utcDateClamped(
          exhausted.year,
          exhausted.month,
          targetDay,
          hour,
          minute,
        );
        if (!candidate.isAfter(exhausted)) {
          final nextMonth = exhausted.month == 12 ? 1 : exhausted.month + 1;
          final nextYear =
              exhausted.month == 12 ? exhausted.year + 1 : exhausted.year;
          candidate = _utcDateClamped(
            nextYear,
            nextMonth,
            targetDay,
            hour,
            minute,
          );
        }
        return candidate;
    }
  }

  /// Convenience wrapper accepting a [ServiceAccount].
  static DateTime predictForService({
    required ServiceAccount service,
    required DateTime exhaustedAtUtc,
    DateTime? firstMessageAtUtc,
  }) {
    return predictResetUtc(
      windowType: service.windowType,
      exhaustedAtUtc: exhaustedAtUtc,
      windowDuration: service.windowDuration,
      firstMessageAtUtc: firstMessageAtUtc,
      fixedHourUtc: service.fixedHourUtc,
      fixedMinuteUtc: service.fixedMinuteUtc,
      fixedWeekday: service.fixedWeekday,
      fixedDayOfMonth: service.fixedDayOfMonth,
    );
  }

  /// Computes the remaining windows for the rest of the local day starting
  /// from [anchorResetUtc].
  ///
  /// Uses [location] (from `package:timezone`) when provided so DST transitions
  /// (23-hour spring-forward and 25-hour fall-back days) are computed accurately.
  /// If [location] is null, uses system local timezone via [DateTime.toLocal].
  static List<TimetableSlot> computeRestOfDayTimetable({
    required WindowType windowType,
    required DateTime anchorResetUtc,
    required Duration windowDuration,
    tz.Location? location,
    int maxSlots = 12,
  }) {
    if (!windowType.supportsRestOfDayTimetable) {
      return const [];
    }
    final step =
        windowDuration.inMinutes > 0 ? windowDuration : const Duration(hours: 5);
    final anchorUtc = anchorResetUtc.toUtc();

    final DateTime endOfLocalDayUtc;
    if (location != null) {
      final localAnchor = tz.TZDateTime.from(anchorUtc, location);
      final nextMidnightLocal = tz.TZDateTime(
        location,
        localAnchor.year,
        localAnchor.month,
        localAnchor.day + 1,
      );
      endOfLocalDayUtc = nextMidnightLocal.toUtc();
    } else {
      final localAnchor = anchorUtc.toLocal();
      final nextMidnightLocal = DateTime(
        localAnchor.year,
        localAnchor.month,
        localAnchor.day + 1,
      );
      endOfLocalDayUtc = nextMidnightLocal.toUtc();
    }

    final slots = <TimetableSlot>[];
    var cursor = anchorUtc;
    var index = 0;

    while (cursor.isBefore(endOfLocalDayUtc) && index < maxSlots) {
      final end = cursor.add(step);
      slots.add(
        TimetableSlot(
          windowStartUtc: cursor,
          windowEndUtc: end,
          isNextReset: index == 0,
        ),
      );
      if (windowType == WindowType.fixedDaily) {
        break;
      }
      cursor = end;
      index++;
    }

    return slots;
  }

  static DateTime _utcDateClamped(
    int year,
    int month,
    int targetDay,
    int hour,
    int minute,
  ) {
    final daysInMonth = DateTime.utc(year, month + 1, 0).day;
    final clampedDay = targetDay > daysInMonth ? daysInMonth : targetDay;
    return DateTime.utc(year, month, clampedDay, hour, minute);
  }
}
