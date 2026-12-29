import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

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
    required this.dockBg,
    required this.dockControl,
    required this.dockPrimary,
    required this.dockPrimaryInk,
    required this.pillAvailableBg,
    required this.pillAvailableFg,
    required this.pillCoolingBg,
    required this.pillCoolingFg,
    required this.pillSoonBg,
    required this.pillSoonFg,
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
  final Color dockBg;
  final Color dockControl;
  final Color dockPrimary;
  final Color dockPrimaryInk;
  final Color pillAvailableBg;
  final Color pillAvailableFg;
  final Color pillCoolingBg;
  final Color pillCoolingFg;
  final Color pillSoonBg;
  final Color pillSoonFg;

  static const light = BackAtColors(
    canvas: Color(0xFFFFFFFF),
    surface: Color(0xFFF4F5F7),
    surfaceSubtle: Color(0xFFECEEF1),
    border: Color(0xFFE6E8EC),
    textPrimary: Color(0xFF111315),
    textSecondary: Color(0xFF4A5058),
    textMuted: Color(0xFF6E747C),
    accent: Color(0xFF0087A8),
    available: Color(0xFF16A34A),
    warning: Color(0xFFD97706),
    dockBg: Color(0xFF0D0E10),
    dockControl: Color(0xFF1C1F24),
    dockPrimary: Color(0xFFFFFFFF),
    dockPrimaryInk: Color(0xFF0D0E10),
    pillAvailableBg: Color(0xFFA6F556),
    pillAvailableFg: Color(0xFF0F2A03),
    pillCoolingBg: Color(0xFFFF9457),
    pillCoolingFg: Color(0xFF331300),
    pillSoonBg: Color(0xFF7CC8FF),
    pillSoonFg: Color(0xFF052238),
  );

  static const dark = BackAtColors(
    canvas: Color(0xFF0C0D0F),
    surface: Color(0xFF16181C),
    surfaceSubtle: Color(0xFF1F2329),
    border: Color(0xFF252930),
    textPrimary: Color(0xFFF3F4F6),
    textSecondary: Color(0xFFB0B6BE),
    textMuted: Color(0xFF8E959E),
    accent: Color(0xFF0099BD),
    available: Color(0xFF22C55E),
    warning: Color(0xFFF59E0B),
    dockBg: Color(0xFF1C1F24),
    dockControl: Color(0xFF252930),
    dockPrimary: Color(0xFFFFFFFF),
    dockPrimaryInk: Color(0xFF0D0E10),
    pillAvailableBg: Color(0xFF1F3B12),
    pillAvailableFg: Color(0xFFA6F556),
    pillCoolingBg: Color(0xFF3D2111),
    pillCoolingFg: Color(0xFFFFA36B),
    pillSoonBg: Color(0xFF112A3E),
    pillSoonFg: Color(0xFF8DD0FF),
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
    Color? dockBg,
    Color? dockControl,
    Color? dockPrimary,
    Color? dockPrimaryInk,
    Color? pillAvailableBg,
    Color? pillAvailableFg,
    Color? pillCoolingBg,
    Color? pillCoolingFg,
    Color? pillSoonBg,
    Color? pillSoonFg,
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
      dockBg: dockBg ?? this.dockBg,
      dockControl: dockControl ?? this.dockControl,
      dockPrimary: dockPrimary ?? this.dockPrimary,
      dockPrimaryInk: dockPrimaryInk ?? this.dockPrimaryInk,
      pillAvailableBg: pillAvailableBg ?? this.pillAvailableBg,
      pillAvailableFg: pillAvailableFg ?? this.pillAvailableFg,
      pillCoolingBg: pillCoolingBg ?? this.pillCoolingBg,
      pillCoolingFg: pillCoolingFg ?? this.pillCoolingFg,
      pillSoonBg: pillSoonBg ?? this.pillSoonBg,
      pillSoonFg: pillSoonFg ?? this.pillSoonFg,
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
      dockBg: Color.lerp(dockBg, other.dockBg, t)!,
      dockControl: Color.lerp(dockControl, other.dockControl, t)!,
      dockPrimary: Color.lerp(dockPrimary, other.dockPrimary, t)!,
      dockPrimaryInk: Color.lerp(dockPrimaryInk, other.dockPrimaryInk, t)!,
      pillAvailableBg: Color.lerp(pillAvailableBg, other.pillAvailableBg, t)!,
      pillAvailableFg: Color.lerp(pillAvailableFg, other.pillAvailableFg, t)!,
      pillCoolingBg: Color.lerp(pillCoolingBg, other.pillCoolingBg, t)!,
      pillCoolingFg: Color.lerp(pillCoolingFg, other.pillCoolingFg, t)!,
      pillSoonBg: Color.lerp(pillSoonBg, other.pillSoonBg, t)!,
      pillSoonFg: Color.lerp(pillSoonFg, other.pillSoonFg, t)!,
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
          borderRadius: BorderRadius.circular(26),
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
          letterSpacing: -0.3,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: c.surfaceSubtle,
        isDense: true,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: c.accent, width: 1.5),
        ),
        hintStyle: TextStyle(color: c.textMuted, fontSize: 14),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: isDark ? const Color(0xFFF3F4F6) : c.dockBg,
          foregroundColor: isDark ? const Color(0xFF0C0D0F) : Colors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(999),
          ),
          textStyle: const TextStyle(
            fontSize: 13.5,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: c.textPrimary,
          side: BorderSide(color: c.border),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(999),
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
            fontSize: 13.5,
            fontWeight: FontWeight.w600,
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
