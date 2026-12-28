enum WindowType {
  fromFirstMessage('from_first_message', 'From first message'),
  fromExhaustion('from_exhaustion', 'From exhaustion'),
  fixedDaily('fixed_daily', 'Fixed daily'),
  weekly('weekly', 'Weekly'),
  monthlyCredits('monthly_credits', 'Monthly credits'),
  custom('custom', 'Custom');

  const WindowType(this.storageKey, this.label);

  final String storageKey;
  final String label;

  static WindowType fromStorageKey(String key) {
    return WindowType.values.firstWhere(
      (e) => e.storageKey == key,
      orElse: () => WindowType.custom,
    );
  }

  String get explanation => switch (this) {
        WindowType.fromFirstMessage =>
          'Window starts from your first message in the session, not when you hit the limit.',
        WindowType.fromExhaustion =>
          'Cooldown begins at the moment your usage runs out.',
        WindowType.fixedDaily =>
          'Resets once per day at a fixed UTC time.',
        WindowType.weekly =>
          'Resets once per week on a fixed day and time.',
        WindowType.monthlyCredits =>
          'Resets once per month on your billing or cycle day.',
        WindowType.custom =>
          'Custom duration starting from exhaustion or manually adjusted.',
      };

  bool get supportsRestOfDayTimetable => switch (this) {
        WindowType.fromFirstMessage ||
        WindowType.fromExhaustion ||
        WindowType.fixedDaily ||
        WindowType.custom =>
          true,
        WindowType.weekly || WindowType.monthlyCredits => false,
      };
}
