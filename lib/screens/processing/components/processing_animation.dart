import 'package:flutter/material.dart';
import 'package:clip_squeeze/animations/pulse_animation.dart';
import 'package:clip_squeeze/animations/floating_widget.dart';
import 'package:clip_squeeze/constants/app_assets.dart';
import 'package:clip_squeeze/constants/app_colors.dart';
import 'package:clip_squeeze/constants/app_dimens.dart';
import 'package:clip_squeeze/utils/size_config.dart';
import 'package:clip_squeeze/utils/spacing.dart';

class ProcessingAnimation extends StatelessWidget {
  final double progress;

  const ProcessingAnimation({super.key, required this.progress});

  @override
  Widget build(BuildContext context) {
    final percent = (progress * 100).toInt();

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          FloatingWidget(
            floatRange: 6,
            duration: const Duration(seconds: 2),
            child: PulseAnimation(
              minScale: 0.97,
              maxScale: 1.03,
              duration: const Duration(milliseconds: 1000),
              child: SizedBox(
                width: SizeConfig.widthMultiplier * 50,
                height: SizeConfig.widthMultiplier * 50,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Outer glow ring
                    Container(
                      width: SizeConfig.widthMultiplier * 50,
                      height: SizeConfig.widthMultiplier * 50,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.primary.withOpacity(0.2),
                            blurRadius: 30,
                            spreadRadius: 10,
                          ),
                        ],
                      ),
                    ),
                    // Background circle track
                    Container(
                      width: SizeConfig.widthMultiplier * 50,
                      height: SizeConfig.widthMultiplier * 50,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.primaryLight.withOpacity(0.3),
                      ),
                    ),
                    // Circular progress indicator
                    SizedBox(
                      width: SizeConfig.widthMultiplier * 50,
                      height: SizeConfig.widthMultiplier * 50,
                      child: CircularProgressIndicator(
                        value: progress,
                        strokeWidth: SizeConfig.widthMultiplier * 1.5,
                        backgroundColor: AppColors.grey200,
                        valueColor: const AlwaysStoppedAnimation<Color>(
                          AppColors.primary,
                        ),
                        strokeCap: StrokeCap.round,
                      ),
                    ),
                    // Center content
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: SizeConfig.widthMultiplier * 14,
                          height: SizeConfig.widthMultiplier * 14,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: AppColors.primaryGradient,
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(SizeConfig.widthMultiplier * 2.5),
                            child: Image.asset(
                              AppAssets.logo,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                        Spacing.y(1),
                        Text(
                          '$percent%',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: SizeConfig.textMultiplier * 2.8,
                            fontWeight: FontWeight.w700,
                            color: AppColors.primary,
                            letterSpacing: -1,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
