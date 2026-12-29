import 'dart:math' as math;

import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../ui/theme/app_theme.dart';

/// Material Design tonal squircle containing a crisp, local-only vector
/// reproduction of each AI service's recognizable brand silhouette.
class ServiceBrandIcon extends StatelessWidget {
  const ServiceBrandIcon({
    super.key,
    required this.serviceName,
    required this.colorHex,
    this.presetId,
    this.iconKey,
    this.size = 38,
    this.solid = false,
    this.borderColor,
    this.borderWidth = 0,
  });

  final String serviceName;
  final String colorHex;
  final String? presetId;
  final String? iconKey;
  final double size;
  final bool solid;
  final Color? borderColor;
  final double borderWidth;

  @override
  Widget build(BuildContext context) {
    final brandColor = parseHexColor(colorHex);
    final key = _resolveBrandKey(
      serviceName: serviceName,
      presetId: presetId,
      iconKey: iconKey,
    );
    final radius = (size * 0.31).clamp(8.0, 14.0);
    final fgColor = solid ? Colors.white : brandColor;
    final bgColor = solid
        ? brandColor
        : brandColor.withValues(alpha: 0.13);

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(radius),
        border: borderWidth > 0 && borderColor != null
            ? Border.all(color: borderColor!, width: borderWidth)
            : null,
      ),
      alignment: Alignment.center,
      child: key == 'custom'
          ? Icon(
              iconForKey(iconKey ?? 'cpu'),
              size: size * 0.52,
              color: fgColor,
            )
          : CustomPaint(
              size: Size.square(size * 0.56),
              painter: _BrandGlyphPainter(brandKey: key, color: fgColor),
            ),
    );
  }

  static String _resolveBrandKey({
    required String serviceName,
    String? presetId,
    String? iconKey,
  }) {
    final id = (presetId ?? '').toLowerCase();
    final name = serviceName.toLowerCase();

    if (id.contains('claude') || name.contains('claude')) return 'claude';
    if (id.contains('chatgpt') ||
        name.contains('chatgpt') ||
        name.contains('openai')) {
      return 'chatgpt';
    }
    if (id.contains('gemini') || name.contains('gemini')) return 'gemini';
    if (id.contains('cursor') || name.contains('cursor')) return 'cursor';
    if (id.contains('lovable') || name.contains('lovable')) return 'lovable';
    if (id.contains('bolt') || name.contains('bolt')) return 'bolt';
    if (id.contains('antigravity') || name.contains('antigravity')) {
      return 'antigravity';
    }
    if (id.contains('perplexity') || name.contains('perplexity')) {
      return 'perplexity';
    }
    if (id.contains('grok') || name.contains('grok')) return 'grok';
    if (id.contains('copilot') || name.contains('copilot')) return 'copilot';

    return switch (iconKey) {
      'sparkles' => 'claude',
      'message_square' => 'chatgpt',
      'orbit' => 'gemini',
      'code' => 'cursor',
      'wand' => 'lovable',
      'zap' => 'bolt',
      'compass' => 'antigravity',
      'search' => 'perplexity',
      'terminal' => 'grok',
      'git_branch' => 'copilot',
      _ => 'custom',
    };
  }
}

class _BrandGlyphPainter extends CustomPainter {
  const _BrandGlyphPainter({
    required this.brandKey,
    required this.color,
  });

  final String brandKey;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final cx = w / 2;
    final cy = h / 2;

    switch (brandKey) {
      case 'claude':
        // Radiating organic starburst mark
        final paint = Paint()
          ..color = color
          ..strokeWidth = w * 0.13
          ..strokeCap = StrokeCap.round
          ..style = PaintingStyle.stroke;
        const rays = 8;
        for (var i = 0; i < rays; i++) {
          final angle = (i * 2 * math.pi / rays) - math.pi / 6;
          final innerR = w * 0.12;
          final outerR = i.isEven ? w * 0.45 : w * 0.36;
          canvas.drawLine(
            Offset(cx + math.cos(angle) * innerR, cy + math.sin(angle) * innerR),
            Offset(cx + math.cos(angle) * outerR, cy + math.sin(angle) * outerR),
            paint,
          );
        }

      case 'chatgpt':
        // Interlocking 6-petal hexagonal knot
        final paint = Paint()
          ..color = color
          ..strokeWidth = w * 0.1
          ..style = PaintingStyle.stroke
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round;
        for (var i = 0; i < 6; i++) {
          canvas.save();
          canvas.translate(cx, cy);
          canvas.rotate(i * math.pi / 3);
          final r = Rect.fromCenter(
            center: Offset(0, -h * 0.18),
            width: w * 0.34,
            height: h * 0.44,
          );
          canvas.drawRRect(
            RRect.fromRectAndRadius(r, Radius.circular(w * 0.16)),
            paint,
          );
          canvas.restore();
        }

      case 'gemini':
        // 4-point concave sparkle star
        final path = Path()
          ..moveTo(cx, h * 0.04)
          ..quadraticBezierTo(cx, cy, w * 0.96, cy)
          ..quadraticBezierTo(cx, cy, cx, h * 0.96)
          ..quadraticBezierTo(cx, cy, w * 0.04, cy)
          ..quadraticBezierTo(cx, cy, cx, h * 0.04)
          ..close();
        canvas.drawPath(path, Paint()..color = color);

      case 'cursor':
        // Isometric cube with bright play/arrow facet
        final outer = Path()
          ..moveTo(cx, h * 0.06)
          ..lineTo(w * 0.9, h * 0.28)
          ..lineTo(w * 0.9, h * 0.72)
          ..lineTo(cx, h * 0.94)
          ..lineTo(w * 0.1, h * 0.72)
          ..lineTo(w * 0.1, h * 0.28)
          ..close();
        canvas.drawPath(
          outer,
          Paint()
            ..color = color.withValues(alpha: 0.22)
            ..style = PaintingStyle.fill,
        );
        canvas.drawPath(
          outer,
          Paint()
            ..color = color
            ..strokeWidth = w * 0.09
            ..strokeJoin = StrokeJoin.round
            ..style = PaintingStyle.stroke,
        );
        final facet = Path()
          ..moveTo(cx, h * 0.5)
          ..lineTo(w * 0.9, h * 0.28)
          ..lineTo(cx, h * 0.06)
          ..lineTo(w * 0.1, h * 0.28)
          ..close();
        canvas.drawPath(facet, Paint()..color = color);
        canvas.drawLine(
          Offset(cx, h * 0.5),
          Offset(cx, h * 0.94),
          Paint()
            ..color = color
            ..strokeWidth = w * 0.085,
        );

      case 'lovable':
        // Tilted soft heart silhouette
        final path = Path()
          ..moveTo(cx, h * 0.88)
          ..cubicTo(w * 0.06, h * 0.62, w * 0.04, h * 0.24, w * 0.28, h * 0.16)
          ..cubicTo(w * 0.42, h * 0.11, cx, h * 0.26, cx, h * 0.34)
          ..cubicTo(cx, h * 0.26, w * 0.58, h * 0.11, w * 0.72, h * 0.16)
          ..cubicTo(w * 0.96, h * 0.24, w * 0.94, h * 0.62, cx, h * 0.88)
          ..close();
        canvas.drawPath(path, Paint()..color = color);

      case 'bolt':
        // Sharp angled lightning bolt
        final path = Path()
          ..moveTo(w * 0.58, h * 0.06)
          ..lineTo(w * 0.16, h * 0.54)
          ..lineTo(w * 0.48, h * 0.54)
          ..lineTo(w * 0.40, h * 0.94)
          ..lineTo(w * 0.84, h * 0.44)
          ..lineTo(w * 0.52, h * 0.44)
          ..close();
        canvas.drawPath(path, Paint()..color = color);

      case 'antigravity':
        // Upward parabolic arch / delta trajectory
        final path = Path()
          ..moveTo(w * 0.12, h * 0.84)
          ..quadraticBezierTo(cx, -h * 0.08, w * 0.88, h * 0.84);
        canvas.drawPath(
          path,
          Paint()
            ..color = color
            ..strokeWidth = w * 0.18
            ..strokeCap = StrokeCap.round
            ..style = PaintingStyle.stroke,
        );

      case 'perplexity':
        // Symmetrical prism diamond + cross axes
        final paint = Paint()
          ..color = color
          ..strokeWidth = w * 0.095
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round
          ..style = PaintingStyle.stroke;
        canvas.drawLine(Offset(cx, h * 0.08), Offset(cx, h * 0.92), paint);
        final rect = Rect.fromCenter(
          center: Offset(cx, cy),
          width: w * 0.64,
          height: h * 0.44,
        );
        canvas.drawRect(rect, paint);
        final wing = Path()
          ..moveTo(w * 0.18, h * 0.28)
          ..lineTo(cx, h * 0.5)
          ..lineTo(w * 0.82, h * 0.28)
          ..moveTo(w * 0.18, h * 0.72)
          ..lineTo(cx, h * 0.5)
          ..lineTo(w * 0.82, h * 0.72);
        canvas.drawPath(wing, paint);

      case 'grok':
        // Ring bisected by bold diagonal slash
        final paint = Paint()
          ..color = color
          ..strokeWidth = w * 0.13
          ..strokeCap = StrokeCap.round
          ..style = PaintingStyle.stroke;
        canvas.drawCircle(Offset(cx, cy), w * 0.34, paint);
        canvas.drawLine(
          Offset(w * 0.12, h * 0.86),
          Offset(w * 0.88, h * 0.14),
          paint,
        );

      case 'copilot':
        // Rounded visor silhouette with twin eyes
        final outer = RRect.fromRectAndRadius(
          Rect.fromCenter(
            center: Offset(cx, cy + h * 0.04),
            width: w * 0.86,
            height: h * 0.62,
          ),
          Radius.circular(w * 0.28),
        );
        canvas.drawRRect(
          outer,
          Paint()
            ..color = color
            ..strokeWidth = w * 0.11
            ..style = PaintingStyle.stroke,
        );
        final eyePaint = Paint()..color = color;
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(
              center: Offset(cx - w * 0.17, cy + h * 0.04),
              width: w * 0.12,
              height: h * 0.2,
            ),
            Radius.circular(w * 0.06),
          ),
          eyePaint,
        );
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(
              center: Offset(cx + w * 0.17, cy + h * 0.04),
              width: w * 0.12,
              height: h * 0.2,
            ),
            Radius.circular(w * 0.06),
          ),
          eyePaint,
        );

      default:
        canvas.drawCircle(
          Offset(cx, cy),
          w * 0.3,
          Paint()..color = color,
        );
    }
  }

  @override
  bool shouldRepaint(covariant _BrandGlyphPainter oldDelegate) =>
      oldDelegate.brandKey != brandKey || oldDelegate.color != color;
}

/// Safe fallback for Material icon usage when needed.
IconData fallbackServiceIcon() => LucideIcons.cpu;
