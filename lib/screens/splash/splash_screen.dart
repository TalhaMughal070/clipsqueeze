import 'package:flutter/material.dart';
import 'package:clip_squeeze/animations/fade_in_widget.dart';
import 'package:clip_squeeze/animations/popup_animation.dart';
import 'package:clip_squeeze/constants/app_assets.dart';
import 'package:clip_squeeze/constants/app_colors.dart';
import 'package:clip_squeeze/constants/app_strings.dart';
import 'package:clip_squeeze/constants/app_text_styles.dart';
import 'package:clip_squeeze/screens/home/home_screen.dart';
import 'package:clip_squeeze/screens/splash/components/splash_tagline.dart';
import 'package:clip_squeeze/utils/nav.dart';
import 'package:clip_squeeze/utils/size_config.dart';
import 'package:clip_squeeze/utils/spacing.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigate();
  }

  void _navigate() async {
    await Future.delayed(const Duration(milliseconds: 2800));
    if (!mounted) return;
    Nav.offAll(const HomeScreen(), context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: AppColors.splashGradient,
        ),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              PopupAnimation(
                delay: 200,
                duration: const Duration(milliseconds: 700),
                startScale: 0.3,
                child: Container(
                  width: SizeConfig.widthMultiplier * 28,
                  height: SizeConfig.widthMultiplier * 28,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: const LinearGradient(
                      colors: [AppColors.primary, AppColors.accent],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary.withOpacity(0.5),
                        blurRadius: 40,
                        spreadRadius: 0,
                        offset: const Offset(0, 16),
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(SizeConfig.widthMultiplier * 4),
                    child: Image.asset(
                      AppAssets.logo,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ),
              Spacing.y(5),
              FadeInWidget(
                delay: 500,
                duration: const Duration(milliseconds: 600),
                child: ShaderMask(
                  shaderCallback: (bounds) => const LinearGradient(
                    colors: [AppColors.primary, AppColors.accent],
                  ).createShader(bounds),
                  child: Text(
                    AppStrings.appName,
                    style: AppTextStyles.appTitle.copyWith(
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              Spacing.y(1),
              const SplashTagline(),
              Spacing.y(8),
              FadeInWidget(
                delay: 1200,
                duration: const Duration(milliseconds: 600),
                child: SizedBox(
                  width: SizeConfig.widthMultiplier * 8,
                  height: SizeConfig.widthMultiplier * 8,
                  child: const CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
                    strokeWidth: 2.5,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
