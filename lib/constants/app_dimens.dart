import 'package:flutter/material.dart';
import 'package:clip_squeeze/constants/app_colors.dart';

/// ClipSqueeze UI Constants — spacing, radius, shadows
class AppDimens {
  AppDimens._();

  // Padding
  static const double paddingXS = 4;
  static const double paddingSM = 8;
  static const double paddingMD = 12;
  static const double paddingLG = 16;
  static const double paddingXL = 20;
  static const double paddingXXL = 24;
  static const double padding3XL = 32;

  // Radius
  static const double radiusSM = 8;
  static const double radiusMD = 12;
  static const double radiusLG = 16;
  static const double radiusXL = 20;
  static const double radiusXXL = 24;
  static const double radiusPill = 50;

  static List<BoxShadow> get cardShadow => [
        BoxShadow(
          color: AppColors.primary.withOpacity(0.08),
          blurRadius: 20,
          spreadRadius: 0,
          offset: const Offset(0, 6),
        ),
        BoxShadow(
          color: Colors.black.withOpacity(0.04),
          blurRadius: 8,
          spreadRadius: 0,
          offset: const Offset(0, 2),
        ),
      ];

  static List<BoxShadow> get primaryShadow => [
        BoxShadow(
          color: AppColors.primary.withOpacity(0.35),
          blurRadius: 20,
          spreadRadius: 0,
          offset: const Offset(0, 8),
        ),
      ];

  static List<BoxShadow> get accentShadow => [
        BoxShadow(
          color: AppColors.accent.withOpacity(0.35),
          blurRadius: 16,
          spreadRadius: 0,
          offset: const Offset(0, 6),
        ),
      ];

  static List<BoxShadow> get softShadow => [
        BoxShadow(
          color: Colors.black.withOpacity(0.06),
          blurRadius: 12,
          spreadRadius: 0,
          offset: const Offset(0, 4),
        ),
      ];
}
