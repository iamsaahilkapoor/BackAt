import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../ui/theme/app_theme.dart';
import 'countdown_text.dart';

/// Material 3 / Apple-style circular cooldown progress ring with tabular-nums
/// countdown centered inside.
class CooldownProgressRing extends StatelessWidget {
  const CooldownProgressRing({
    super.key,
    required this.exhaustedAtUtc,
    required this.resetAtUtc,
    required this.nowUtc,
    required this.color,
    this.size = 128,
  });

  final DateTime exhaustedAtUtc;
  final DateTime resetAtUtc;
  final DateTime nowUtc;
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    final c = context.backAtColors;
    final totalMs = math.max(1, resetAtUtc.difference(exhaustedAtUtc).inMilliseconds);
    final elapsedMs = nowUtc.difference(exhaustedAtUtc).inMilliseconds.clamp(0, totalMs);
    final progress = (elapsedMs / totalMs).clamp(0.0, 1.0);
    final remaining = resetAtUtc.difference(nowUtc);
    final safeRemaining = remaining.isNegative ? Duration.zero : remaining;

    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CustomPaint(
            size: Size.square(size),
            painter: _RingPainter(
              progress: progress,
              trackColor: c.border,
              fillColor: color,
              strokeWidth: 7,
            ),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                CountdownText.formatDuration(safeRemaining),
                style: TextStyle(
                  color: c.textPrimary,
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  letterSpacing: -0.4,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
              const SizedBox(height: 2),
              Text(
                '${(progress * 100).round()}% elapsed',
                style: TextStyle(
                  color: c.textMuted,
                  fontSize: 11,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  const _RingPainter({
    required this.progress,
    required this.trackColor,
    required this.fillColor,
    required this.strokeWidth,
  });

  final double progress;
  final Color trackColor;
  final Color fillColor;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - strokeWidth) / 2;

    final trackPaint = Paint()
      ..color = trackColor
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    canvas.drawCircle(center, radius, trackPaint);

    if (progress > 0) {
      final fillPaint = Paint()
        ..color = fillColor
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.round
        ..style = PaintingStyle.stroke;

      final sweep = 2 * math.pi * progress;
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        -math.pi / 2,
        sweep,
        false,
        fillPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _RingPainter oldDelegate) =>
      oldDelegate.progress != progress ||
      oldDelegate.fillColor != fillColor ||
      oldDelegate.trackColor != trackColor;
}
