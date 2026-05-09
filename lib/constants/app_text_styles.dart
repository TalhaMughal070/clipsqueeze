import 'package:flutter/material.dart';
import 'package:clip_squeeze/constants/app_colors.dart';
import 'package:clip_squeeze/utils/size_config.dart';

/// ClipSqueeze — Centralized Typography System
///
/// Scale is based on SizeConfig.textMultiplier (% of screen height).
/// All sizes are responsive and scale across screen sizes.
///
/// SCALE REFERENCE (on a ~6" phone, 1 unit ≈ 7–8px):
///   1.0 → ~8px   (tiny, avoid)
///   1.2 → ~10px  (micro labels)
///   1.4 → ~11px  (captions / muted)
///   1.6 → ~13px  (body small)
///   1.8 → ~14px  (body / secondary)
///   2.0 → ~16px  (body primary / subtitle)
///   2.3 → ~18px  (card title)
///   2.6 → ~20px  (screen title)
///   3.0 → ~24px  (section header)
///   3.5 → ~28px  (hero title)
///   4.0 → ~32px  (display)
///   5.0 → ~40px  (progress number)

class AppTextStyles {
  AppTextStyles._();

  // ─────────────────────────────────────────
  // 📌 DISPLAY — Hero numbers & splash title
  // ─────────────────────────────────────────

  /// Splash screen app name (e.g. "ClipSqueeze")
  static TextStyle get appTitle => TextStyle(
        fontFamily: 'Poppins',
        fontSize: SizeConfig.textMultiplier * 2.6,
        fontWeight: FontWeight.w700,
        color: AppColors.textPrimary,
        letterSpacing: -1.0,
      );

  /// Large progress percentage (e.g. "72%")
  static TextStyle get progressPercent => TextStyle(
        fontFamily: 'Poppins',
        fontSize: SizeConfig.textMultiplier * 5.0,
        fontWeight: FontWeight.w800,
        color: AppColors.primary,
        letterSpacing: -2.0,
      );

  /// Result screen big stat number (e.g. "64%")
  static TextStyle get displayStat => TextStyle(
        fontFamily: 'Poppins',
        fontSize: SizeConfig.textMultiplier * 3.5,
        fontWeight: FontWeight.w700,
        color: AppColors.primary,
        letterSpacing: -1.0,
      );

  // ─────────────────────────────────────────
  // 📌 HEADINGS — Screen & section titles
  // ─────────────────────────────────────────

  /// Main screen title (e.g. "Choose Preset", "Processing...")
  static TextStyle get screenTitle => TextStyle(
        fontFamily: 'Poppins',
        fontSize: SizeConfig.textMultiplier * 2.6,
        fontWeight: FontWeight.w700,
        color: AppColors.textPrimary,
        letterSpacing: -0.3,
      );

  /// Section header inside a screen (e.g. "Video Info", "Output Settings")
  static TextStyle get sectionTitle => TextStyle(
        fontFamily: 'Poppins',
        fontSize: SizeConfig.textMultiplier * 2.0,
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimary,
      );

  // ─────────────────────────────────────────
  // 📌 CARDS & COMPONENTS
  // ─────────────────────────────────────────

  /// Card title / preset name (e.g. "720p HD", "360p Low")
  static TextStyle get cardTitle => TextStyle(
        fontFamily: 'Poppins',
        fontSize: SizeConfig.textMultiplier * 2.0,
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimary,
      );

  /// Card subtitle / detail (e.g. "~2.1 MB estimated")
  static TextStyle get cardSubtitle => TextStyle(
        fontFamily: 'Poppins',
        fontSize: SizeConfig.textMultiplier * 1.6,
        fontWeight: FontWeight.w400,
        color: AppColors.textSecondary,
      );

  /// Stat value in result/info cards (e.g. "4.2 MB", "21s")
  static TextStyle get statValue => TextStyle(
        fontFamily: 'Poppins',
        fontSize: SizeConfig.textMultiplier * 2.2,
        fontWeight: FontWeight.w700,
        color: AppColors.textPrimary,
        letterSpacing: -0.5,
      );

  /// Stat label below stat value (e.g. "Original Size", "Duration")
  static TextStyle get statLabel => TextStyle(
        fontFamily: 'Poppins',
        fontSize: SizeConfig.textMultiplier * 1.4,
        fontWeight: FontWeight.w500,
        color: AppColors.textMuted,
      );

  // ─────────────────────────────────────────
  // 📌 BODY TEXT
  // ─────────────────────────────────────────

  /// Primary body text (readable content, descriptions)
  static TextStyle get body => TextStyle(
        fontFamily: 'Poppins',
        fontSize: SizeConfig.textMultiplier * 1.8,
        fontWeight: FontWeight.w400,
        color: AppColors.textPrimary,
        height: 1.5,
      );

  /// Secondary body / hints (muted, supporting info)
  static TextStyle get bodySecondary => TextStyle(
        fontFamily: 'Poppins',
        fontSize: SizeConfig.textMultiplier * 1.7,
        fontWeight: FontWeight.w400,
        color: AppColors.textSecondary,
        height: 1.5,
      );

  /// Small descriptive text (e.g. screen subtitles like "Please wait...")
  static TextStyle get subtitle => TextStyle(
        fontFamily: 'Poppins',
        fontSize: SizeConfig.textMultiplier * 1.6,
        fontWeight: FontWeight.w400,
        color: AppColors.textSecondary,
        height: 1.4,
      );

  // ─────────────────────────────────────────
  // 📌 LABELS & CAPTIONS
  // ─────────────────────────────────────────

  /// Caption / muted hint text (timestamps, file formats, etc.)
  static TextStyle get caption => TextStyle(
        fontFamily: 'Poppins',
        fontSize: SizeConfig.textMultiplier * 1.4,
        fontWeight: FontWeight.w400,
        color: AppColors.textMuted,
      );

  /// Tiny label for chips, tags, and badges
  static TextStyle get badge => TextStyle(
        fontFamily: 'Poppins',
        fontSize: SizeConfig.textMultiplier * 1.3,
        fontWeight: FontWeight.w600,
        color: Colors.white,
        letterSpacing: 0.2,
      );

  /// Info/warning banner text (e.g. "Do not close the app")
  static TextStyle get infoText => TextStyle(
        fontFamily: 'Poppins',
        fontSize: SizeConfig.textMultiplier * 1.5,
        fontWeight: FontWeight.w400,
        color: AppColors.primary,
      );

  // ─────────────────────────────────────────
  // 📌 BUTTONS
  // ─────────────────────────────────────────

  /// Primary button label
  static TextStyle get buttonPrimary => TextStyle(
        fontFamily: 'Poppins',
        fontSize: SizeConfig.textMultiplier * 1.8,
        fontWeight: FontWeight.w600,
        color: Colors.white,
        letterSpacing: 0.3,
      );

  /// Secondary / ghost button label
  static TextStyle get buttonSecondary => TextStyle(
        fontFamily: 'Poppins',
        fontSize: SizeConfig.textMultiplier * 1.7,
        fontWeight: FontWeight.w600,
        color: AppColors.primary,
        letterSpacing: 0.2,
      );

  /// Small button / text-link style
  static TextStyle get buttonSmall => TextStyle(
        fontFamily: 'Poppins',
        fontSize: SizeConfig.textMultiplier * 1.5,
        fontWeight: FontWeight.w500,
        color: AppColors.primary,
      );

  // ─────────────────────────────────────────
  // 📌 NAVIGATION / TAB BAR
  // ─────────────────────────────────────────

  /// AppBar title
  static TextStyle get appBarTitle => TextStyle(
        fontFamily: 'Poppins',
        fontSize: SizeConfig.textMultiplier * 2.2,
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimary,
      );
}
