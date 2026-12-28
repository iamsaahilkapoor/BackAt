class TimetableSlot {
  const TimetableSlot({
    required this.windowStartUtc,
    required this.windowEndUtc,
    required this.isNextReset,
  });

  final DateTime windowStartUtc;
  final DateTime windowEndUtc;
  final bool isNextReset;
}
