import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

/// Builds the cohesive Material 3 themes for thango nest.
abstract final class AppTheme {
  static ThemeData dark() => _buildTheme(Brightness.dark);
  static ThemeData light() => _buildTheme(Brightness.light);

  static ThemeData _buildTheme(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    final canvas = isDark ? AppColors.darkCanvas : AppColors.lightCanvas;
    final surface = isDark ? AppColors.darkSurface : AppColors.lightSurface;
    final card = isDark ? AppColors.darkCard : AppColors.lightCard;
    final outline = isDark ? AppColors.darkOutline : AppColors.lightOutline;
    final textPrimary = isDark
        ? AppColors.darkTextPrimary
        : AppColors.lightTextPrimary;
    final textSecondary = isDark
        ? AppColors.darkTextSecondary
        : AppColors.lightTextSecondary;

    final colorScheme = ColorScheme(
      brightness: brightness,
      primary: AppColors.ember,
      onPrimary: const Color(0xFF1A0E0A),
      primaryContainer: isDark
          ? const Color(0xFF42211B)
          : const Color(0xFFFFE5DD),
      onPrimaryContainer: isDark
          ? const Color(0xFFFFD8CE)
          : const Color(0xFF4F1609),
      secondary: AppColors.marigold,
      onSecondary: const Color(0xFF1F1504),
      secondaryContainer: isDark
          ? const Color(0xFF3E2E14)
          : const Color(0xFFFFF0CF),
      onSecondaryContainer: isDark
          ? const Color(0xFFFFE5AF)
          : const Color(0xFF4D3303),
      tertiary: AppColors.lagoon,
      onTertiary: const Color(0xFF06201E),
      tertiaryContainer: isDark
          ? const Color(0xFF133330)
          : const Color(0xFFD6F5F1),
      onTertiaryContainer: isDark
          ? const Color(0xFFBDF5EF)
          : const Color(0xFF063D38),
      error: AppColors.disconnected,
      onError: const Color(0xFF2B0909),
      errorContainer: isDark
          ? const Color(0xFF42191C)
          : const Color(0xFFFFE2E2),
      onErrorContainer: isDark
          ? const Color(0xFFFFD1D1)
          : const Color(0xFF621212),
      surface: canvas,
      onSurface: textPrimary,
      surfaceContainerLowest: isDark ? const Color(0xFF0C0A0E) : Colors.white,
      surfaceContainerLow: surface,
      surfaceContainer: card,
      surfaceContainerHigh: isDark
          ? const Color(0xFF2D2735)
          : const Color(0xFFECE3D6),
      surfaceContainerHighest: isDark
          ? const Color(0xFF393142)
          : const Color(0xFFE3D8C8),
      onSurfaceVariant: textSecondary,
      outline: outline,
      outlineVariant: outline.withValues(alpha: 0.55),
    );

    final baseText = isDark
        ? Typography.material2021().white
        : Typography.material2021().black;

    final bodyFont = GoogleFonts.plusJakartaSansTextTheme(baseText).apply(
      bodyColor: textPrimary,
      displayColor: textPrimary,
    );

    final textTheme = bodyFont.copyWith(
      displayLarge: GoogleFonts.bricolageGrotesque(
        fontSize: 44,
        fontWeight: FontWeight.w800,
        height: 1.04,
        letterSpacing: -1.4,
        color: textPrimary,
      ),
      displayMedium: GoogleFonts.bricolageGrotesque(
        fontSize: 34,
        fontWeight: FontWeight.w800,
        height: 1.08,
        letterSpacing: -1.0,
        color: textPrimary,
      ),
      headlineLarge: GoogleFonts.bricolageGrotesque(
        fontSize: 28,
        fontWeight: FontWeight.w700,
        height: 1.15,
        letterSpacing: -0.6,
        color: textPrimary,
      ),
      headlineMedium: GoogleFonts.bricolageGrotesque(
        fontSize: 22,
        fontWeight: FontWeight.w700,
        height: 1.2,
        letterSpacing: -0.4,
        color: textPrimary,
      ),
      titleLarge: GoogleFonts.bricolageGrotesque(
        fontSize: 19,
        fontWeight: FontWeight.w700,
        height: 1.25,
        color: textPrimary,
      ),
      titleMedium: GoogleFonts.plusJakartaSans(
        fontSize: 16,
        fontWeight: FontWeight.w700,
        height: 1.3,
        color: textPrimary,
      ),
      titleSmall: GoogleFonts.plusJakartaSans(
        fontSize: 14,
        fontWeight: FontWeight.w700,
        height: 1.3,
        color: textPrimary,
      ),
      bodyLarge: GoogleFonts.plusJakartaSans(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        height: 1.5,
        color: textPrimary,
      ),
      bodyMedium: GoogleFonts.plusJakartaSans(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        height: 1.45,
        color: textSecondary,
      ),
      labelLarge: GoogleFonts.plusJakartaSans(
        fontSize: 14,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.1,
        color: textPrimary,
      ),
      labelMedium: GoogleFonts.plusJakartaSans(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.3,
        color: textSecondary,
      ),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: canvas,
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        foregroundColor: textPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: textTheme.titleLarge,
      ),
      cardTheme: CardThemeData(
        color: card,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          side: BorderSide(color: outline.withValues(alpha: 0.7)),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          textStyle: GoogleFonts.plusJakartaSans(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.1,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          side: BorderSide(color: outline, width: 1.3),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          textStyle: GoogleFonts.plusJakartaSans(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.1,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 16,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: outline),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: outline),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppColors.ember, width: 1.8),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: surface,
        indicatorColor: AppColors.ember.withValues(alpha: isDark ? 0.24 : 0.18),
        height: 70,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return GoogleFonts.plusJakartaSans(
            fontSize: 11.5,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            color: selected ? textPrimary : textSecondary,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(
            color: selected ? AppColors.ember : textSecondary,
            size: 22,
          );
        }),
      ),
      navigationRailTheme: NavigationRailThemeData(
        backgroundColor: surface,
        indicatorColor: AppColors.ember.withValues(alpha: isDark ? 0.24 : 0.18),
        selectedIconTheme: const IconThemeData(color: AppColors.ember),
        unselectedIconTheme: IconThemeData(color: textSecondary),
        selectedLabelTextStyle: GoogleFonts.plusJakartaSans(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          color: textPrimary,
        ),
        unselectedLabelTextStyle: GoogleFonts.plusJakartaSans(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: textSecondary,
        ),
      ),
      dividerTheme: DividerThemeData(
        color: outline.withValues(alpha: 0.65),
        thickness: 1,
      ),
    );
  }

  /// Monospace style for room codes and diagnostic endpoints.
  static TextStyle mono({
    required double fontSize,
    FontWeight fontWeight = FontWeight.w700,
    Color? color,
    double letterSpacing = 0,
  }) {
    return GoogleFonts.jetBrainsMono(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      letterSpacing: letterSpacing,
    );
  }
}
