import 'package:flutter/material.dart';

/// ClipSqueeze — App Color Palette
class AppColors {
  AppColors._();

  // 🎨 Primary Purple Palette
  static const Color primary = Color(0xFF6C63FF);
  static const Color primaryDark = Color(0xFF5A52E0);
  static const Color primaryLight = Color(0xFFEEEDFF);
  static const Color primaryMid = Color(0xFF7B73FF);

  // 🟢 Accent
  static const Color accent = Color(0xFF00C9A7);
  static const Color accentDark = Color(0xFF00A88C);
  static const Color accentLight = Color(0xFFE0FDF7);

  // 🔴 Status
  static const Color danger = Color(0xFFFF5252);
  static const Color dangerLight = Color(0xFFFFEEEE);
  static const Color warning = Color(0xFFFFB74D);
  static const Color warningLight = Color(0xFFFFF8E1);
  static const Color success = Color(0xFF00C9A7);
  static const Color successLight = Color(0xFFE0FDF7);
  static const Color info = Color(0xFF448AFF);
  static const Color infoLight = Color(0xFFE8F1FF);

  // ⬜ Light Theme Backgrounds
  static const Color bgColor = Color(0xFFFFFFFF);
  static const Color bgSecondary = Color(0xFFF5F5F5);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color cardBg = Color(0xFFF5F5F5);
  static const Color white = Colors.white;
  static const Color black = Colors.black;

  // 🌑 Dark Theme Backgrounds
  static const Color darkBg = Color(0xFF121212);
  static const Color darkSurface = Color(0xFF1E1E1E);
  static const Color darkCard = Color(0xFF252525);
  static const Color darkBorder = Color(0xFF2E2E2E);

  // 🟫 Text shades (Light)
  static const Color textPrimary = Color(0xFF1A1A1A);
  static const Color textSecondary = Color(0xFF555555);
  static const Color textMuted = Color(0xFF888888);
  static const Color textLight = Color(0xFFBBBBBB);

  // ▫️ Grey scale
  static const Color grey50 = Color(0xFFF9F9F9);
  static const Color grey100 = Color(0xFFF0F0F0);
  static const Color grey200 = Color(0xFFE0E0E0);
  static const Color grey300 = Color(0xFFCCCCCC);
  static const Color grey400 = Color(0xFFAAAAAA);

  // 🌈 Preset Colors
  static const Color highQualityColor = Color(0xFF6C63FF);
  static const Color mediumQualityColor = Color(0xFF00C9A7);
  static const Color lowQualityColor = Color(0xFFFFB74D);

  // 🌈 Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF6C63FF), Color(0xFF5A52E0)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient accentGradient = LinearGradient(
    colors: [Color(0xFF00C9A7), Color(0xFF00A88C)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient splashGradient = LinearGradient(
    colors: [Color(0xFF1A1A2E), Color(0xFF16213E)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient heroGradient = LinearGradient(
    colors: [Color(0xFF6C63FF), Color(0xFF00C9A7)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient savingsGradient = LinearGradient(
    colors: [Color(0xFF00C9A7), Color(0xFF6C63FF)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
