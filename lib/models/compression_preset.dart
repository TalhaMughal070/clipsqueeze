import 'package:flutter/material.dart';
import 'package:clip_squeeze/constants/app_colors.dart';
import 'package:clip_squeeze/constants/app_strings.dart';

enum PresetType { high, medium, low }

/// Model representing a compression quality preset
class CompressionPreset {
  final PresetType type;
  final String label;
  final String resolution;
  final String description;
  final int targetHeight;
  final String videoBitrate;
  final String audioBitrate;
  final Color color;
  final IconData icon;

  const CompressionPreset({
    required this.type,
    required this.label,
    required this.resolution,
    required this.description,
    required this.targetHeight,
    required this.videoBitrate,
    required this.audioBitrate,
    required this.color,
    required this.icon,
  });

  static const List<CompressionPreset> all = [
    CompressionPreset(
      type: PresetType.high,
      label: AppStrings.highQuality,
      resolution: AppStrings.preset720p,
      description: 'Best quality, moderate compression',
      targetHeight: 720,
      videoBitrate: '2000k',
      audioBitrate: '128k',
      color: AppColors.highQualityColor,
      icon: Icons.high_quality_rounded,
    ),
    CompressionPreset(
      type: PresetType.medium,
      label: AppStrings.mediumQuality,
      resolution: AppStrings.preset480p,
      description: 'Balanced quality and size',
      targetHeight: 480,
      videoBitrate: '1000k',
      audioBitrate: '96k',
      color: AppColors.mediumQualityColor,
      icon: Icons.tune_rounded,
    ),
    CompressionPreset(
      type: PresetType.low,
      label: AppStrings.lowQuality,
      resolution: AppStrings.preset360p,
      description: 'Maximum compression, small file',
      targetHeight: 360,
      videoBitrate: '500k',
      audioBitrate: '64k',
      color: AppColors.lowQualityColor,
      icon: Icons.compress_rounded,
    ),
  ];
}
