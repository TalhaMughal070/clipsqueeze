import 'package:flutter/material.dart';
import 'package:clip_squeeze/animations/slide_in_left_widget.dart';
import 'package:clip_squeeze/animations/slide_in_right_widget.dart';
import 'package:clip_squeeze/constants/app_colors.dart';
import 'package:clip_squeeze/constants/app_dimens.dart';
import 'package:clip_squeeze/models/compression_result.dart';
import 'package:clip_squeeze/utils/file_size_formatter.dart';
import 'package:clip_squeeze/utils/size_config.dart';
import 'package:clip_squeeze/utils/spacing.dart';

class ResultStatsRow extends StatelessWidget {
  final CompressionResult result;

  const ResultStatsRow({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: SlideInFromLeftAnimation(
                duration: const Duration(milliseconds: 500),
                delay: 300,
                child: _StatBox(
                  label: 'Original',
                  value: FileSizeFormatter.format(result.originalSizeBytes),
                  color: AppColors.danger,
                  icon: Icons.videocam_rounded,
                  isDark: isDark,
                ),
              ),
            ),
            Spacing.x(3),
            Expanded(
              child: SlideInFromRightAnimation(
                duration: const Duration(milliseconds: 500),
                delay: 300,
                child: _StatBox(
                  label: 'Compressed',
                  value: FileSizeFormatter.format(result.compressedSizeBytes),
                  color: AppColors.accent,
                  icon: Icons.compress_rounded,
                  isDark: isDark,
                ),
              ),
            ),
          ],
        ),
        Spacing.y(2.5),
        SlideInFromLeftAnimation(
          duration: const Duration(milliseconds: 500),
          delay: 450,
          child: Container(
            width: double.infinity,
            padding: Spacing.all(4),
            decoration: BoxDecoration(
              gradient: AppColors.savingsGradient,
              borderRadius: BorderRadius.circular(AppDimens.radiusXL),
              boxShadow: [
                BoxShadow(
                  color: AppColors.accent.withOpacity(0.3),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Total Space Saved',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: SizeConfig.textMultiplier * 1.3,
                        color: Colors.white.withOpacity(0.8),
                      ),
                    ),
                    Spacing.y(0.3),
                    Text(
                      FileSizeFormatter.format(result.savedBytes),
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: SizeConfig.textMultiplier * 2.8,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                        letterSpacing: -0.5,
                      ),
                    ),
                  ],
                ),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: SizeConfig.widthMultiplier * 4,
                    vertical: SizeConfig.heightMultiplier * 1,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(AppDimens.radiusPill),
                  ),
                  child: Text(
                    '${result.savedPercent.toStringAsFixed(0)}% saved',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: SizeConfig.textMultiplier * 1.5,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _StatBox extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  final IconData icon;
  final bool isDark;

  const _StatBox({
    required this.label,
    required this.value,
    required this.color,
    required this.icon,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(SizeConfig.widthMultiplier * 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(AppDimens.radiusXL),
        border: Border.all(
          color: color.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: SizeConfig.widthMultiplier * 5.5),
          Spacing.y(1.5),
          Text(
            value,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: SizeConfig.textMultiplier * 2,
              fontWeight: FontWeight.w700,
              color: color,
              letterSpacing: -0.5,
            ),
          ),
          Spacing.y(0.3),
          Text(
            label,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: SizeConfig.textMultiplier * 1.25,
              color: isDark ? AppColors.textLight : AppColors.textMuted,
            ),
          ),
        ],
      ),
    );
  }
}
