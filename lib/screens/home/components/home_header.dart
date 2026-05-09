import 'package:flutter/material.dart';
import 'package:clip_squeeze/animations/fade_in_widget.dart';
import 'package:clip_squeeze/animations/slide_in_top_widget.dart';
import 'package:clip_squeeze/animations/zoom_tap_widget.dart';
import 'package:clip_squeeze/constants/app_assets.dart';
import 'package:clip_squeeze/constants/app_colors.dart';
import 'package:clip_squeeze/constants/app_strings.dart';
import 'package:clip_squeeze/constants/app_text_styles.dart';
import 'package:clip_squeeze/providers/theme_provider.dart';
import 'package:clip_squeeze/utils/size_config.dart';
import 'package:clip_squeeze/utils/spacing.dart';
import 'package:clip_squeeze/screens/privacy/privacy_policy_screen.dart';
import 'package:clip_squeeze/utils/nav.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:provider/provider.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();
    final isDark = themeProvider.isDarkMode;

    return SlideInFromTopAnimation(
      duration: const Duration(milliseconds: 550),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Left Side: Logo + Name + Tagline
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  FadeInWidget(
                    delay: 50,
                    child: Image.asset(
                      AppAssets.logo,
                      width: SizeConfig.widthMultiplier * 8,
                      height: SizeConfig.widthMultiplier * 8,
                    ),
                  ),
                  Spacing.x(2.5),
                  FadeInWidget(
                    delay: 100,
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
                ],
              ),
              Spacing.y(0.5),
              FadeInWidget(
                delay: 200,
                child: Text(
                  'Compress. Share. Done.',
                  style: AppTextStyles.caption.copyWith(
                    color: isDark ? AppColors.textLight : AppColors.textSecondary,
                  ),
                ),
              ),
            ],
          ),

          // Right Side: Icons
          Row(
            children: [
              FadeInWidget(
                delay: 250,
                child: ZoomTapWidget(
                  onTap: () async {
                    final url = Uri.parse('https://talhamughal070.github.io/clipsqueeze-privacy-policy/');
                    if (await canLaunchUrl(url)) {
                      await launchUrl(url, mode: LaunchMode.externalApplication);
                    }
                  },
                  child: Container(
                    width: SizeConfig.widthMultiplier * 11,
                    height: SizeConfig.widthMultiplier * 11,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isDark ? AppColors.darkCard : Colors.white,
                      border: Border.all(
                        color: AppColors.primary.withOpacity(0.2),
                        width: 1,
                      ),
                    ),
                    child: Icon(
                      Icons.info_outline_rounded,
                      color: isDark ? Colors.white : AppColors.primary,
                      size: SizeConfig.widthMultiplier * 5.5,
                    ),
                  ),
                ),
              ),
              Spacing.x(2),
              FadeInWidget(
                delay: 300,
                child: ZoomTapWidget(
                  onTap: () => themeProvider.toggleTheme(),
                  child: Container(
                    width: SizeConfig.widthMultiplier * 11,
                    height: SizeConfig.widthMultiplier * 11,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isDark ? AppColors.darkCard : Colors.white,
                      border: Border.all(
                        color: AppColors.primary.withOpacity(0.2),
                        width: 1,
                      ),
                    ),
                    child: Icon(
                      isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
                      color: isDark ? Colors.white : AppColors.primary,
                      size: SizeConfig.widthMultiplier * 5.5,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
