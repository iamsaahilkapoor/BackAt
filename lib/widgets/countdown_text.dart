import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';

class CountdownText {
  const CountdownText._();

  static String formatDuration(Duration d) {
    if (d <= Duration.zero) return '00:00:00';
    final days = d.inDays;
    final hours = d.inHours.remainder(24);
    final minutes = d.inMinutes.remainder(60);
    final seconds = d.inSeconds.remainder(60);

    String two(int n) => n.toString().padLeft(2, '0');
    if (days > 0) {
      return '${days}d ${two(hours)}h ${two(minutes)}m';
    }
    return '${two(hours)}:${two(minutes)}:${two(seconds)}';
  }

  static String formatResetTimeLocal(DateTime utcTime) {
    final local = utcTime.toLocal();
    final now = DateTime.now();
    final isToday = local.year == now.year &&
        local.month == now.month &&
        local.day == now.day;
    final tomorrow = now.add(const Duration(days: 1));
    final isTomorrow = local.year == tomorrow.year &&
        local.month == tomorrow.month &&
        local.day == tomorrow.day;

    final timeStr = DateFormat.jm().format(local);
    if (isToday) return timeStr;
    if (isTomorrow) return 'Tomorrow $timeStr';
    return '${DateFormat.MMMd().format(local)}, $timeStr';
  }
}

class LiveCountdownBadge extends StatelessWidget {
  const LiveCountdownBadge({
    super.key,
    required this.remaining,
    required this.style,
  });

  final Duration remaining;
  final TextStyle style;

  @override
  Widget build(BuildContext context) {
    return Text(
      CountdownText.formatDuration(remaining),
      style: style.copyWith(
        fontFeatures: const [FontFeature.tabularFigures()],
      ),
    );
  }
}
