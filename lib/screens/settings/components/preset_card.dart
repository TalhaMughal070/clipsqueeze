import 'package:flutter/material.dart';
import 'package:clip_squeeze/animations/zoom_tap_widget.dart';
import 'package:clip_squeeze/constants/app_colors.dart';
import 'package:clip_squeeze/constants/app_dimens.dart';
import 'package:clip_squeeze/models/compression_preset.dart';
import 'package:clip_squeeze/utils/size_config.dart';
import 'package:clip_squeeze/utils/spacing.dart';

class PresetCard extends StatelessWidget {
  final CompressionPreset preset;
  final bool isSelected;
  final VoidCallback onTap;

  const PresetCard({
    super.key,
    required this.preset,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return ZoomTapWidget(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeInOut,
        padding: Spacing.all(4),
        decoration: BoxDecoration(
          color: isSelected
              ? preset.color.withOpacity(0.1)
              : (isDark ? AppColors.darkCard : AppColors.cardBg),
          borderRadius: BorderRadius.circular(AppDimens.radiusXL),
          border: Border.all(
            color: isSelected
                ? preset.color
                : (isDark ? AppColors.darkBorder : AppColors.grey200),
            width: isSelected ? 2 : 1,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: preset.color.withOpacity(0.2),
                    blurRadius: 16,
                    offset: const Offset(0, 6),
                  ),
                ]
              : AppDimens.softShadow,
        ),
        child: Row(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              width: SizeConfig.widthMultiplier * 13,
              height: SizeConfig.widthMultiplier * 13,
              decoration: BoxDecoration(
                color: isSelected
                    ? preset.color
                    : preset.color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(AppDimens.radiusMD),
              ),
              child: Icon(
                preset.icon,
                color: isSelected ? Colors.white : preset.color,
                size: SizeConfig.widthMultiplier * 6.5,
              ),
            ),
            Spacing.x(4),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        preset.label,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: SizeConfig.textMultiplier * 1.65,
                          fontWeight: FontWeight.w600,
                          color: isDark ? Colors.white : AppColors.textPrimary,
                        ),
                      ),
                      Spacing.x(2),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: SizeConfig.widthMultiplier * 2.5,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: preset.color.withOpacity(0.12),
                          borderRadius: BorderRadius.circular(AppDimens.radiusPill),
                        ),
                        child: Text(
                          preset.resolution,
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: SizeConfig.textMultiplier * 1.15,
                            fontWeight: FontWeight.w600,
                            color: preset.color,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Spacing.y(0.5),
                  Text(
                    preset.description,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: SizeConfig.textMultiplier * 1.3,
                      color: isDark ? AppColors.textLight : AppColors.textMuted,
                    ),
                  ),
                ],
              ),
            ),
            AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              width: SizeConfig.widthMultiplier * 6,
              height: SizeConfig.widthMultiplier * 6,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isSelected ? preset.color : Colors.transparent,
                border: Border.all(
                  color: isSelected
                      ? preset.color
                      : (isDark ? AppColors.darkBorder : AppColors.grey300),
                  width: 2,
                ),
              ),
              child: isSelected
                  ? const Icon(
                      Icons.check_rounded,
                      color: Colors.white,
                      size: 14,
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}
