import 'package:flutter/material.dart';
import 'package:clip_squeeze/constants/app_colors.dart';
import 'package:clip_squeeze/constants/app_dimens.dart';
import 'package:clip_squeeze/utils/size_config.dart';
import 'package:clip_squeeze/utils/spacing.dart';

class StatCard extends StatelessWidget {
  final String label;
  final String value;
  final String? subtitle;
  final Color? color;
  final IconData? icon;
  final bool isHighlight;

  const StatCard({
    super.key,
    required this.label,
    required this.value,
    this.subtitle,
    this.color,
    this.icon,
    this.isHighlight = false,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardColor = isDark ? AppColors.darkCard : AppColors.cardBg;
    final effectiveColor = color ?? AppColors.primary;

    return Container(
      padding: Spacing.all(4),
      decoration: BoxDecoration(
        color: isHighlight
            ? effectiveColor.withOpacity(0.1)
            : cardColor,
        borderRadius: BorderRadius.circular(AppDimens.radiusXL),
        border: Border.all(
          color: isHighlight
              ? effectiveColor.withOpacity(0.25)
              : (isDark ? AppColors.darkBorder : AppColors.grey100),
          width: 1.2,
        ),
        boxShadow: isHighlight ? [] : AppDimens.softShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              if (icon != null) ...[
                Container(
                  width: SizeConfig.widthMultiplier * 8,
                  height: SizeConfig.widthMultiplier * 8,
                  decoration: BoxDecoration(
                    color: effectiveColor.withOpacity(0.15),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    icon,
                    color: effectiveColor,
                    size: SizeConfig.widthMultiplier * 4,
                  ),
                ),
                Spacing.x(2.5),
              ],
              Text(
                label,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: SizeConfig.textMultiplier * 1.3,
                  fontWeight: FontWeight.w500,
                  color: isHighlight
                      ? effectiveColor
                      : (isDark ? AppColors.textLight : AppColors.textMuted),
                ),
              ),
            ],
          ),
          Spacing.y(1),
          Text(
            value,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: SizeConfig.textMultiplier * 2.4,
              fontWeight: FontWeight.w700,
              color: isHighlight
                  ? effectiveColor
                  : Theme.of(context).textTheme.bodyLarge?.color,
              letterSpacing: -0.5,
            ),
          ),
          if (subtitle != null) ...[
            Spacing.y(0.3),
            Text(
              subtitle!,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: SizeConfig.textMultiplier * 1.2,
                color: isDark ? AppColors.textLight : AppColors.textMuted,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
