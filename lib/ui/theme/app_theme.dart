import 'package:material_ui/material_ui.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

@immutable
class BackAtColors extends ThemeExtension<BackAtColors> {
  const BackAtColors({
    required this.canvas,
    required this.surface,
    required this.surfaceSubtle,
    required this.border,
    required this.textPrimary,
    required this.textSecondary,
    required this.textMuted,
    required this.accent,
    required this.available,
    required this.warning,
  });

  final Color canvas;
  final Color surface;
  final Color surfaceSubtle;
  final Color border;
  final Color textPrimary;
  final Color textSecondary;
  final Color textMuted;
  final Color accent;
  final Color available;
  final Color warning;

  static const light = BackAtColors(
    canvas: Color(0xFFF6F7F8),
    surface: Color(0xFFFFFFFF),
    surfaceSubtle: Color(0xFFEEF1F4),
    border: Color(0xFFE1E5EA),
    textPrimary: Color(0xFF14171A),
    textSecondary: Color(0xFF4F5861),
    textMuted: Color(0xFF7C8691),
    accent: Color(0xFF0087A8),
    available: Color(0xFF16A34A),
    warning: Color(0xFFD97706),
  );

  static const dark = BackAtColors(
    canvas: Color(0xFF101214),
    surface: Color(0xFF181B1F),
    surfaceSubtle: Color(0xFF202429),
    border: Color(0xFF2A2F36),
    textPrimary: Color(0xFFF1F3F5),
    textSecondary: Color(0xFFA3ABB4),
    textMuted: Color(0xFF6E7781),
    accent: Color(0xFF0099BD),
    available: Color(0xFF22C55E),
    warning: Color(0xFFF59E0B),
  );

  @override
  BackAtColors copyWith({
    Color? canvas,
    Color? surface,
    Color? surfaceSubtle,
    Color? border,
    Color? textPrimary,
    Color? textSecondary,
    Color? textMuted,
    Color? accent,
    Color? available,
    Color? warning,
  }) {
    return BackAtColors(
      canvas: canvas ?? this.canvas,
      surface: surface ?? this.surface,
      surfaceSubtle: surfaceSubtle ?? this.surfaceSubtle,
      border: border ?? this.border,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textMuted: textMuted ?? this.textMuted,
      accent: accent ?? this.accent,
      available: available ?? this.available,
      warning: warning ?? this.warning,
    );
  }

  @override
  BackAtColors lerp(ThemeExtension<BackAtColors>? other, double t) {
    if (other is! BackAtColors) return this;
    return BackAtColors(
      canvas: Color.lerp(canvas, other.canvas, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceSubtle: Color.lerp(surfaceSubtle, other.surfaceSubtle, t)!,
      border: Color.lerp(border, other.border, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      available: Color.lerp(available, other.available, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
    );
  }
}

class AppTheme {
  const AppTheme._();

  static const Color brandTeal = Color(0xFF0087A8);

  static ThemeData light() => _build(Brightness.light, BackAtColors.light);

  static ThemeData dark() => _build(Brightness.dark, BackAtColors.dark);

  static ThemeData _build(Brightness brightness, BackAtColors c) {
    final isDark = brightness == Brightness.dark;
    final scheme = ColorScheme(
      brightness: brightness,
      primary: c.accent,
      onPrimary: Colors.white,
      secondary: c.textSecondary,
      onSecondary: c.surface,
      error: const Color(0xFFDC2626),
      onError: Colors.white,
      surface: c.surface,
      onSurface: c.textPrimary,
      outline: c.border,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: c.canvas,
      extensions: [c],
      cardTheme: CardThemeData(
        color: c.surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: c.border, width: 1),
        ),
      ),
      dividerTheme: DividerThemeData(
        color: c.border,
        thickness: 1,
        space: 1,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: c.canvas,
        foregroundColor: c.textPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: TextStyle(
          color: c.textPrimary,
          fontSize: 18,
          fontWeight: FontWeight.w600,
          letterSpacing: -0.2,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: c.surfaceSubtle,
        isDense: true,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: c.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: c.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: c.accent, width: 1.5),
        ),
        hintStyle: TextStyle(color: c.textMuted, fontSize: 14),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: isDark ? const Color(0xFFF1F3F5) : c.accent,
          foregroundColor: isDark ? const Color(0xFF101214) : Colors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          textStyle: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: c.textPrimary,
          side: BorderSide(color: c.border),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          textStyle: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: c.accent,
          textStyle: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

extension BackAtThemeX on BuildContext {
  BackAtColors get backAtColors =>
      Theme.of(this).extension<BackAtColors>() ?? BackAtColors.light;
}

IconData iconForKey(String key) {
  return switch (key) {
    'sparkles' => LucideIcons.sparkles,
    'message_square' => LucideIcons.messageSquare,
    'orbit' => LucideIcons.orbit,
    'code' => LucideIcons.code,
    'wand' => LucideIcons.wandSparkles,
    'zap' => LucideIcons.zap,
    'compass' => LucideIcons.compass,
    'search' => LucideIcons.search,
    'terminal' => LucideIcons.terminal,
    'git_branch' => LucideIcons.gitBranch,
    _ => LucideIcons.cpu,
  };
}

Color parseHexColor(String hex, {Color fallback = AppTheme.brandTeal}) {
  final cleaned = hex.replaceFirst('#', '').trim();
  if (cleaned.length == 6) {
    final val = int.tryParse('FF$cleaned', radix: 16);
    if (val != null) return Color(val);
  } else if (cleaned.length == 8) {
    final val = int.tryParse(cleaned, radix: 16);
    if (val != null) return Color(val);
  }
  return fallback;
}
