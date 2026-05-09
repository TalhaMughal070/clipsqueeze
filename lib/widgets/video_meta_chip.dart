import 'package:flutter/material.dart';
import 'package:clip_squeeze/constants/app_colors.dart';
import 'package:clip_squeeze/utils/size_config.dart';
import 'package:clip_squeeze/utils/spacing.dart';

class VideoMetaChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color? color;

  const VideoMetaChip({
    super.key,
    required this.icon,
    required this.label,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final effectiveColor = color ?? AppColors.primary;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: SizeConfig.widthMultiplier * 3.5,
        vertical: SizeConfig.heightMultiplier * 0.8,
      ),
      decoration: BoxDecoration(
        color: isDark
            ? AppColors.darkCard
            : effectiveColor.withOpacity(0.08),
        borderRadius: BorderRadius.circular(50),
        border: Border.all(
          color: effectiveColor.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: SizeConfig.widthMultiplier * 4,
            color: effectiveColor,
          ),
          Spacing.x(1.5),
          Text(
            label,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: SizeConfig.textMultiplier * 1.35,
              fontWeight: FontWeight.w500,
              color: isDark ? Colors.white : effectiveColor,
            ),
          ),
        ],
      ),
    );
  }
}
