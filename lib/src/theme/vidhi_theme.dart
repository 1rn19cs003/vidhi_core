import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class VidhiColors {
  static const Color primary = Color(0xFFE25C22);
  static const Color primaryDark = Color(0xFF922E0D);
  static const Color primaryLight = Color(0xFFF2796B);
  static const Color primaryBg = Color(0xFFFFF1EB);
  static const Color secondary = Color(0xFFF8A393);
  static const Color backgroundDark = Color(0xFF1E1C2A);
  static const Color bgLight = Color(0xFFF6F6F6);
  static const Color white = Color(0xFFFFFFFF);
  static const Color whiteOff = Color(0xFFFFFDF9);
  static const Color surfaceAlt = Color(0xFFFAFAFA);
  static const Color textPrimary = Color(0xFF2A2A2A);
  static const Color textSecondary = Color(0xFF5C5C5C);
  static const Color border = Color(0xFFE0E0E0);
  static const Color divider = Color(0xFFEEEEEE);
  static const Color gray100 = Color(0xFFF5F5F5);
  static const Color gray200 = Color(0xFFF3F4F6);
  static const Color gray500 = Color(0xFF9CA3AF);
  static const Color gray600 = Color(0xFF6B7280);
  static const Color gray700 = Color(0xFF4B5563);
  static const Color success = Color(0xFF10B981);
  static const Color successBg = Color(0xFFE6F4EA);
  static const Color successDark = Color(0xFF065F46);
  static const Color warningBg = Color(0xFFFEF3C7);
  static const Color warningText = Color(0xFFB45309);
  static const Color warningDark = Color(0xFF854D0E);
  static const Color error = Color(0xFFEF4444);
  static const Color errorBg = Color(0xFFFEF2F2);
  static const Color errorDark = Color(0xFFB91C1C);
  static const Color infoBg = Color(0xFFEFF6FF);
  static const Color infoDark = Color(0xFF1E40AF);
}

class VidhiTheme {
  static ThemeData customerTheme() {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: const ColorScheme.light(
        primary: VidhiColors.primary,
        primaryContainer: VidhiColors.primaryLight,
        secondary: VidhiColors.secondary,
        secondaryContainer: VidhiColors.surfaceAlt,
        surface: VidhiColors.white,
        surfaceContainerHighest: VidhiColors.surfaceAlt,
        onPrimary: VidhiColors.white,
        onSecondary: VidhiColors.textPrimary,
        onSurface: VidhiColors.textPrimary,
      ),
      scaffoldBackgroundColor: VidhiColors.bgLight,
      textTheme: const TextTheme(
        bodyLarge: TextStyle(color: VidhiColors.textPrimary),
        bodyMedium: TextStyle(color: VidhiColors.textPrimary),
        bodySmall: TextStyle(color: VidhiColors.textSecondary),
        titleMedium: TextStyle(
          fontWeight: FontWeight.w700,
          color: VidhiColors.textPrimary,
        ),
        labelLarge: TextStyle(
          fontWeight: FontWeight.w700,
          color: VidhiColors.textPrimary,
        ),
      ),
      iconTheme: const IconThemeData(size: 20, color: VidhiColors.textPrimary),
      appBarTheme: const AppBarTheme(
        backgroundColor: VidhiColors.white,
        foregroundColor: VidhiColors.textPrimary,
        elevation: 0,
        toolbarHeight: 56,
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: Brightness.dark,
          statusBarBrightness: Brightness.light,
        ),
      ),
      cardTheme: const CardThemeData(
        color: VidhiColors.white,
        elevation: 1,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(16)),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: VidhiColors.primary,
          foregroundColor: VidhiColors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 13),
          textStyle: const TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      inputDecorationTheme: const InputDecorationTheme(
        filled: true,
        fillColor: VidhiColors.surfaceAlt,
        labelStyle: TextStyle(color: VidhiColors.textSecondary),
        floatingLabelStyle: TextStyle(
          color: VidhiColors.primary,
          fontWeight: FontWeight.w600,
        ),
        hintStyle: TextStyle(color: VidhiColors.gray500),
        prefixIconColor: VidhiColors.textSecondary,
        border: OutlineInputBorder(
          borderSide: BorderSide(color: VidhiColors.border),
          borderRadius: BorderRadius.all(Radius.circular(16)),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: VidhiColors.border),
          borderRadius: BorderRadius.all(Radius.circular(16)),
        ),
      ),
    );
  }

  /// Pandit app uses the same cohesive palette with larger typography & touch targets
  static ThemeData panditTheme() {
    final base = customerTheme();
    return base.copyWith(
      scaffoldBackgroundColor: VidhiColors.whiteOff,
      textTheme: base.textTheme.copyWith(
        bodyLarge: const TextStyle(
          fontSize: 16,
          color: VidhiColors.textPrimary,
        ),
        bodyMedium: const TextStyle(
          fontSize: 16,
          color: VidhiColors.textPrimary,
        ),
        titleMedium: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w700,
          color: VidhiColors.textPrimary,
        ),
      ),
    );
  }
}
