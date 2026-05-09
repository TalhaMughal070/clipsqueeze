import 'package:flutter/material.dart';
import 'package:clip_squeeze/animations/fade_in_widget.dart';
import 'package:clip_squeeze/constants/app_colors.dart';
import 'package:clip_squeeze/constants/app_strings.dart';
import 'package:clip_squeeze/utils/size_config.dart';

class SplashTagline extends StatelessWidget {
  const SplashTagline({super.key});

  @override
  Widget build(BuildContext context) {
    return FadeInWidget(
      delay: 800,
      duration: const Duration(milliseconds: 700),
      child: Text(
        AppStrings.appTagline,
        style: TextStyle(
          fontFamily: 'Poppins',
          fontSize: SizeConfig.textMultiplier * 1.8,
          fontWeight: FontWeight.w400,
          color: Colors.white.withOpacity(0.65),
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}
