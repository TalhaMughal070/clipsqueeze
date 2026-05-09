import 'package:flutter/material.dart';
import 'package:clip_squeeze/animations/fade_in_widget.dart';
import 'package:clip_squeeze/animations/floating_widget.dart';
import 'package:clip_squeeze/animations/zoom_tap_widget.dart';
import 'package:clip_squeeze/constants/app_colors.dart';
import 'package:clip_squeeze/constants/app_dimens.dart';
import 'package:clip_squeeze/constants/app_strings.dart';
import 'package:clip_squeeze/utils/size_config.dart';
import 'package:clip_squeeze/utils/spacing.dart';

class HomeHeroCard extends StatelessWidget {
  final VoidCallback onSelectVideo;

  const HomeHeroCard({super.key, required this.onSelectVideo});

  @override
  Widget build(BuildContext context) {
    return FadeInWidget(
      delay: 300,
      duration: const Duration(milliseconds: 600),
      child: ZoomTapWidget(
        onTap: onSelectVideo,
        child: Container(
          width: double.infinity,
          padding: Spacing.all(6),
          decoration: BoxDecoration(
            gradient: AppColors.heroGradient,
            borderRadius: BorderRadius.circular(AppDimens.radiusXXL),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withOpacity(0.35),
                blurRadius: 30,
                offset: const Offset(0, 12),
              ),
            ],
          ),
          child: Column(
            children: [
              FloatingWidget(
                floatRange: 8,
                duration: const Duration(seconds: 2),
                child: Container(
                  width: SizeConfig.widthMultiplier * 24,
                  height: SizeConfig.widthMultiplier * 24,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withOpacity(0.15),
                    border: Border.all(
                      color: Colors.white.withOpacity(0.3),
                      width: 2,
                    ),
                  ),
                  child: Icon(
                    Icons.movie_filter_rounded,
                    color: Colors.white,
                    size: SizeConfig.widthMultiplier * 10,
                  ),
                ),
              ),
              Spacing.y(3),
              Text(
                AppStrings.selectVideo,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: SizeConfig.textMultiplier * 2.4,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                  letterSpacing: -0.3,
                ),
              ),
              Spacing.y(1),
              Text(
                'Pick a video from your gallery\nto start compressing',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: SizeConfig.textMultiplier * 1.45,
                  color: Colors.white.withOpacity(0.75),
                  height: 1.5,
                ),
              ),
              Spacing.y(3.5),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: SizeConfig.widthMultiplier * 8,
                  vertical: SizeConfig.heightMultiplier * 1.6,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(AppDimens.radiusPill),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.add_rounded,
                      color: AppColors.primary,
                      size: 20,
                    ),
                    Spacing.x(2),
                    Text(
                      'Choose Video',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: SizeConfig.textMultiplier * 1.6,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
