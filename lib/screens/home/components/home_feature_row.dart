import 'package:flutter/material.dart';
import 'package:clip_squeeze/animations/staggered_list_animation.dart';
import 'package:clip_squeeze/constants/app_colors.dart';
import 'package:clip_squeeze/constants/app_dimens.dart';
import 'package:clip_squeeze/utils/size_config.dart';
import 'package:clip_squeeze/utils/spacing.dart';

class HomeFeatureRow extends StatelessWidget {
  const HomeFeatureRow({super.key});

  @override
  Widget build(BuildContext context) {
    final features = [
      _FeatureItem(Icons.high_quality_rounded, 'HD Quality', AppColors.primary),
      _FeatureItem(Icons.flash_on_rounded, 'Fast', AppColors.accent),
      _FeatureItem(Icons.ios_share_rounded, 'Easy Share', AppColors.info),
    ];

    return Row(
      children: List.generate(features.length, (i) {
        final f = features[i];
        return Expanded(
          child: StaggeredListAnimation(
            index: i,
            baseDelay: 0.1,
            child: _FeatureCard(item: f),
          ),
        );
      }),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  final _FeatureItem item;

  const _FeatureCard({required this.item});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      margin: Spacing.h(1.5),
      padding: EdgeInsets.symmetric(
        vertical: SizeConfig.heightMultiplier * 2,
        horizontal: SizeConfig.widthMultiplier * 2,
      ),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.cardBg,
        borderRadius: BorderRadius.circular(AppDimens.radiusLG),
        border: Border.all(
          color: item.color.withOpacity(0.15),
          width: 1,
        ),
      ),
      child: Column(
        children: [
          Container(
            width: SizeConfig.widthMultiplier * 10,
            height: SizeConfig.widthMultiplier * 10,
            decoration: BoxDecoration(
              color: item.color.withOpacity(0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(
              item.icon,
              color: item.color,
              size: SizeConfig.widthMultiplier * 5,
            ),
          ),
          Spacing.y(1),
          Text(
            item.label,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: SizeConfig.textMultiplier * 1.25,
              fontWeight: FontWeight.w500,
              color: isDark ? Colors.white : AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}

class _FeatureItem {
  final IconData icon;
  final String label;
  final Color color;

  _FeatureItem(this.icon, this.label, this.color);
}
