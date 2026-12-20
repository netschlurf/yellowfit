import 'package:flutter/material.dart';

/// Farbpalette von Pamuk Fitness: kräftiges Gelb auf Schwarz.
abstract final class AppColors {
  static const Color yellow = Color(0xFFFFD100);
  static const Color black = Color(0xFF0D0D0D);
  static const Color darkGrey = Color(0xFF1A1A1A);
  static const Color white = Color(0xFFFFFFFF);
}

/// Material-3-Theme der App (dunkle Basis).
abstract final class AppTheme {
  static ThemeData get dark {
    const colorScheme = ColorScheme(
      brightness: Brightness.dark,
      primary: AppColors.yellow,
      onPrimary: AppColors.black,
      primaryContainer: AppColors.yellow,
      onPrimaryContainer: AppColors.black,
      secondary: AppColors.darkGrey,
      onSecondary: AppColors.white,
      secondaryContainer: AppColors.darkGrey,
      onSecondaryContainer: AppColors.yellow,
      tertiary: AppColors.white,
      onTertiary: AppColors.black,
      error: Color(0xFFCF6679),
      onError: AppColors.black,
      surface: AppColors.black,
      onSurface: AppColors.white,
      surfaceContainer: AppColors.darkGrey,
      surfaceContainerHigh: AppColors.darkGrey,
      surfaceContainerHighest: AppColors.darkGrey,
      onSurfaceVariant: AppColors.white,
      outline: AppColors.darkGrey,
    );

    final base = ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.black,
    );

    return base.copyWith(
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.black,
        foregroundColor: AppColors.yellow,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          color: AppColors.yellow,
          fontSize: 22,
          fontWeight: FontWeight.w800,
          letterSpacing: 1.2,
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: AppColors.darkGrey,
        indicatorColor: AppColors.yellow,
        iconTheme: WidgetStateProperty.resolveWith(
          (states) => IconThemeData(
            color: states.contains(WidgetState.selected)
                ? AppColors.black
                : AppColors.white,
          ),
        ),
        labelTextStyle: WidgetStateProperty.resolveWith(
          (states) => TextStyle(
            color: states.contains(WidgetState.selected)
                ? AppColors.yellow
                : AppColors.white,
            fontWeight: states.contains(WidgetState.selected)
                ? FontWeight.w700
                : FontWeight.w500,
          ),
        ),
      ),
      textTheme: base.textTheme.apply(
        bodyColor: AppColors.white,
        displayColor: AppColors.white,
      ),
    );
  }
}
