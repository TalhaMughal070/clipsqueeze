import 'package:flutter/material.dart';
import 'package:clip_squeeze/animations/fade_in_widget.dart';
import 'package:clip_squeeze/constants/app_colors.dart';
import 'package:clip_squeeze/constants/app_dimens.dart';
import 'package:clip_squeeze/models/compression_preset.dart';
import 'package:clip_squeeze/utils/file_size_formatter.dart';
import 'package:clip_squeeze/utils/size_config.dart';
import 'package:clip_squeeze/utils/spacing.dart';

class EstimatedSizeCard extends StatelessWidget {
  final int originalSizeBytes;
  final CompressionPreset preset;

  const EstimatedSizeCard({
    super.key,
    required this.originalSizeBytes,
    required this.preset,
  });

  int get _estimatedSize {
    switch (preset.type) {
      case PresetType.high:
        return (originalSizeBytes * 0.55).toInt();
      case PresetType.medium:
        return (originalSizeBytes * 0.35).toInt();
      case PresetType.low:
        return (originalSizeBytes * 0.20).toInt();
    }
  }

  int get _savedSize => originalSizeBytes - _estimatedSize;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return FadeInWidget(
      delay: 200,
      child: Container(
        width: double.infinity,
        padding: Spacing.all(4),
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkCard : AppColors.cardBg,
          borderRadius: BorderRadius.circular(AppDimens.radiusXL),
          border: Border.all(
            color: AppColors.accent.withOpacity(0.2),
            width: 1,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _SizeColumn(
              label: 'Original',
              value: FileSizeFormatter.format(originalSizeBytes),
              color: AppColors.danger,
            ),
            Container(
              height: SizeConfig.heightMultiplier * 5,
              width: 1,
              color: isDark ? AppColors.darkBorder : AppColors.grey200,
            ),
            _SizeColumn(
              label: 'Estimated',
              value: FileSizeFormatter.format(_estimatedSize),
              color: AppColors.accent,
            ),
            Container(
              height: SizeConfig.heightMultiplier * 5,
              width: 1,
              color: isDark ? AppColors.darkBorder : AppColors.grey200,
            ),
            _SizeColumn(
              label: 'Save ~',
              value: FileSizeFormatter.format(_savedSize),
              color: AppColors.primary,
            ),
          ],
        ),
      ),
    );
  }
}

class _SizeColumn extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _SizeColumn({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: SizeConfig.textMultiplier * 1.8,
            fontWeight: FontWeight.w700,
            color: color,
          ),
        ),
        Spacing.y(0.4),
        Text(
          label,
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: SizeConfig.textMultiplier * 1.2,
            color: AppColors.textMuted,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }
}
