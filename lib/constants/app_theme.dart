import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:clip_squeeze/constants/app_colors.dart';
import 'package:clip_squeeze/utils/size_config.dart';

class AppTheme {
  AppTheme._();

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    fontFamily: 'Poppins',
    brightness: Brightness.light,
    scaffoldBackgroundColor: AppColors.bgColor,
    primaryColor: AppColors.primary,

    colorScheme: const ColorScheme(
      brightness: Brightness.light,
      primary: AppColors.primary,
      onPrimary: Colors.white,
      secondary: AppColors.accent,
      onSecondary: Colors.white,
      error: AppColors.danger,
      onError: Colors.white,
      surface: AppColors.surface,
      onSurface: AppColors.textPrimary,
    ),

    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.bgColor,
      elevation: 0,
      scrolledUnderElevation: 0,
      systemOverlayStyle: SystemUiOverlayStyle.dark,
      iconTheme: const IconThemeData(color: AppColors.textPrimary),
      titleTextStyle: TextStyle(
        fontFamily: 'Poppins',
        color: AppColors.textPrimary,
        fontSize: SizeConfig.textMultiplier * 2.2,
        fontWeight: FontWeight.w600,
      ),
    ),

    cardTheme: CardThemeData(
      elevation: 0,
      color: AppColors.cardBg,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),

    textTheme: TextTheme(
      displayLarge: TextStyle(
        fontFamily: 'Poppins',
        color: AppColors.textPrimary,
        fontWeight: FontWeight.w800,
        fontSize: SizeConfig.textMultiplier * 4.0,
        letterSpacing: -1.5,
      ),
      displayMedium: TextStyle(
        fontFamily: 'Poppins',
        color: AppColors.textPrimary,
        fontWeight: FontWeight.w700,
        fontSize: SizeConfig.textMultiplier * 3.5,
        letterSpacing: -1.0,
      ),
      displaySmall: TextStyle(
        fontFamily: 'Poppins',
        color: AppColors.textPrimary,
        fontWeight: FontWeight.w700,
        fontSize: SizeConfig.textMultiplier * 3.0,
        letterSpacing: -0.5,
      ),
      headlineLarge: TextStyle(
        fontFamily: 'Poppins',
        color: AppColors.textPrimary,
        fontWeight: FontWeight.w700,
        fontSize: SizeConfig.textMultiplier * 2.8,
        letterSpacing: -0.3,
      ),
      headlineMedium: TextStyle(
        fontFamily: 'Poppins',
        color: AppColors.textPrimary,
        fontWeight: FontWeight.w600,
        fontSize: SizeConfig.textMultiplier * 2.6,
      ),
      headlineSmall: TextStyle(
        fontFamily: 'Poppins',
        color: AppColors.textPrimary,
        fontWeight: FontWeight.w600,
        fontSize: SizeConfig.textMultiplier * 2.2,
      ),
      titleLarge: TextStyle(
        fontFamily: 'Poppins',
        color: AppColors.textPrimary,
        fontWeight: FontWeight.w600,
        fontSize: SizeConfig.textMultiplier * 2.0,
      ),
      titleMedium: TextStyle(
        fontFamily: 'Poppins',
        color: AppColors.textPrimary,
        fontWeight: FontWeight.w500,
        fontSize: SizeConfig.textMultiplier * 1.8,
      ),
      titleSmall: TextStyle(
        fontFamily: 'Poppins',
        color: AppColors.textSecondary,
        fontWeight: FontWeight.w500,
        fontSize: SizeConfig.textMultiplier * 1.7,
      ),
      bodyLarge: TextStyle(
        fontFamily: 'Poppins',
        color: AppColors.textPrimary,
        fontWeight: FontWeight.w400,
        fontSize: SizeConfig.textMultiplier * 1.8,
        height: 1.5,
      ),
      bodyMedium: TextStyle(
        fontFamily: 'Poppins',
        color: AppColors.textSecondary,
        fontWeight: FontWeight.w400,
        fontSize: SizeConfig.textMultiplier * 1.7,
        height: 1.5,
      ),
      bodySmall: TextStyle(
        fontFamily: 'Poppins',
        color: AppColors.textMuted,
        fontWeight: FontWeight.w400,
        fontSize: SizeConfig.textMultiplier * 1.5,
      ),
      labelLarge: TextStyle(
        fontFamily: 'Poppins',
        color: AppColors.textPrimary,
        fontWeight: FontWeight.w600,
        fontSize: SizeConfig.textMultiplier * 1.6,
      ),
      labelMedium: TextStyle(
        fontFamily: 'Poppins',
        color: AppColors.textSecondary,
        fontWeight: FontWeight.w500,
        fontSize: SizeConfig.textMultiplier * 1.4,
      ),
      labelSmall: TextStyle(
        fontFamily: 'Poppins',
        color: AppColors.textMuted,
        fontWeight: FontWeight.w400,
        fontSize: SizeConfig.textMultiplier * 1.3,
      ),
    ),
  );

  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    fontFamily: 'Poppins',
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.darkBg,
    primaryColor: AppColors.primary,

    colorScheme: const ColorScheme(
      brightness: Brightness.dark,
      primary: Color(0xFF8B80FF),
      onPrimary: Colors.white,
      secondary: Color(0xFF00E0B8),
      onSecondary: Colors.white,
      error: AppColors.danger,
      onError: Colors.white,
      surface: AppColors.darkSurface,
      onSurface: Colors.white,
    ),

    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.darkBg,
      elevation: 0,
      scrolledUnderElevation: 0,
      systemOverlayStyle: SystemUiOverlayStyle.light,
      iconTheme: const IconThemeData(color: Colors.white),
      titleTextStyle: TextStyle(
        fontFamily: 'Poppins',
        color: Colors.white,
        fontSize: SizeConfig.textMultiplier * 2.2,
        fontWeight: FontWeight.w600,
      ),
    ),

    cardTheme: CardThemeData(
      elevation: 0,
      color: AppColors.darkCard,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),

    textTheme: TextTheme(
      displayLarge: TextStyle(
        fontFamily: 'Poppins',
        color: Colors.white,
        fontWeight: FontWeight.w800,
        fontSize: SizeConfig.textMultiplier * 4.0,
        letterSpacing: -1.5,
      ),
      displayMedium: TextStyle(
        fontFamily: 'Poppins',
        color: Colors.white,
        fontWeight: FontWeight.w700,
        fontSize: SizeConfig.textMultiplier * 3.5,
        letterSpacing: -1.0,
      ),
      displaySmall: TextStyle(
        fontFamily: 'Poppins',
        color: Colors.white,
        fontWeight: FontWeight.w700,
        fontSize: SizeConfig.textMultiplier * 3.0,
      ),
      headlineLarge: TextStyle(
        fontFamily: 'Poppins',
        color: Colors.white,
        fontWeight: FontWeight.w700,
        fontSize: SizeConfig.textMultiplier * 2.8,
      ),
      headlineMedium: TextStyle(
        fontFamily: 'Poppins',
        color: Colors.white,
        fontWeight: FontWeight.w600,
        fontSize: SizeConfig.textMultiplier * 2.6,
      ),
      headlineSmall: TextStyle(
        fontFamily: 'Poppins',
        color: Colors.white,
        fontWeight: FontWeight.w600,
        fontSize: SizeConfig.textMultiplier * 2.2,
      ),
      titleLarge: TextStyle(
        fontFamily: 'Poppins',
        color: Colors.white,
        fontWeight: FontWeight.w600,
        fontSize: SizeConfig.textMultiplier * 2.0,
      ),
      titleMedium: TextStyle(
        fontFamily: 'Poppins',
        color: Colors.white,
        fontWeight: FontWeight.w500,
        fontSize: SizeConfig.textMultiplier * 1.8,
      ),
      titleSmall: TextStyle(
        fontFamily: 'Poppins',
        color: Color(0xFF8FA3B1),
        fontWeight: FontWeight.w500,
        fontSize: SizeConfig.textMultiplier * 1.7,
      ),
      bodyLarge: TextStyle(
        fontFamily: 'Poppins',
        color: Colors.white,
        fontWeight: FontWeight.w400,
        fontSize: SizeConfig.textMultiplier * 1.8,
        height: 1.5,
      ),
      bodyMedium: TextStyle(
        fontFamily: 'Poppins',
        color: Color(0xFF8FA3B1),
        fontWeight: FontWeight.w400,
        fontSize: SizeConfig.textMultiplier * 1.7,
        height: 1.5,
      ),
      bodySmall: TextStyle(
        fontFamily: 'Poppins',
        color: Color(0xFFB0C4CE),
        fontWeight: FontWeight.w400,
        fontSize: SizeConfig.textMultiplier * 1.5,
      ),
      labelLarge: TextStyle(
        fontFamily: 'Poppins',
        color: Colors.white,
        fontWeight: FontWeight.w600,
        fontSize: SizeConfig.textMultiplier * 1.6,
      ),
      labelMedium: TextStyle(
        fontFamily: 'Poppins',
        color: Color(0xFF8FA3B1),
        fontWeight: FontWeight.w500,
        fontSize: SizeConfig.textMultiplier * 1.4,
      ),
      labelSmall: TextStyle(
        fontFamily: 'Poppins',
        color: Color(0xFFB0C4CE),
        fontWeight: FontWeight.w400,
        fontSize: SizeConfig.textMultiplier * 1.3,
      ),
    ),
  );
}
