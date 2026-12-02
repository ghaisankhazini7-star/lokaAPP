// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Centralized theme tokens and Material 3 ThemeData for Jelajah Nusantara.
class AppTheme {
  const AppTheme._();

  static const double screenPadding = 22;
  static const double cardRadius = 28;
  static const double compactCardRadius = 20;
  static const double inputRadius = 16;
  static const double pillRadius = 30;
  static const double navBarHeight = 64;
  static const double navBarHorizontalMargin = 38;
  static const double navBarPadding = 6;
  static const double navBarActiveSize = 52;

  static const double spaceXs = 4;
  static const double spaceSm = 8;
  static const double spaceMd = 16;
  static const double spaceLg = 24;
  static const double spaceXl = 32;

  static const Duration fastMotion = Duration(milliseconds: 140);
  static const Duration normalMotion = Duration(milliseconds: 240);
  static const Curve easeCurve = Curves.easeOutCubic;

  /// Bottom scroll padding so scrollable content clears the floating nav bar.
  static double navBarClearance(BuildContext context) {
    return navBarHeight + MediaQuery.paddingOf(context).bottom + 36;
  }

  /// Resolves animation duration respecting system reduced-motion preferences.
  static Duration motionDuration(
    BuildContext context, [
    Duration duration = normalMotion,
  ]) {
    return MediaQuery.disableAnimationsOf(context) ? Duration.zero : duration;
  }

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        brightness: Brightness.light,
        surface: AppColors.surface,
      ),
      fontFamily: 'Plus Jakarta Sans',
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
      ),
      dividerTheme: const DividerThemeData(
        color: AppColors.borderLight,
        thickness: 1,
        space: 1,
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: AppColors.surface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
      ),
      textTheme: const TextTheme(
        headlineLarge: TextStyle(
          fontSize: 30,
          fontWeight: FontWeight.w700,
          color: AppColors.textPrimary,
          letterSpacing: -0.4,
        ),
        headlineMedium: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w700,
          color: AppColors.textPrimary,
          letterSpacing: -0.3,
        ),
        titleLarge: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: AppColors.textPrimary,
        ),
        titleMedium: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
        bodyMedium: TextStyle(
          fontSize: 14,
          height: 1.5,
          color: AppColors.textMuted,
        ),
        bodySmall: TextStyle(fontSize: 12, color: AppColors.textMuted),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.primary,
        contentTextStyle: const TextStyle(color: AppColors.surface),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    );
  }
}
