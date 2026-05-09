import 'package:flutter/material.dart';
import 'package:clip_squeeze/animations/fade_in_widget.dart';
import 'package:clip_squeeze/animations/slide_in_bottom_widget.dart';
import 'package:clip_squeeze/constants/app_colors.dart';
import 'package:clip_squeeze/utils/size_config.dart';
import 'package:clip_squeeze/utils/spacing.dart';
import 'package:clip_squeeze/widgets/custom_back_button.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: SizeConfig.widthMultiplier * 5,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Spacing.y(2.5),
              Row(
                children: [
                  const CustomBackButton(),
                  Spacing.x(4),
                  FadeInWidget(
                    delay: 100,
                    child: Text(
                      'Privacy Policy',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: SizeConfig.textMultiplier * 2.4,
                        fontWeight: FontWeight.w700,
                        color: isDark ? Colors.white : AppColors.textPrimary,
                        letterSpacing: -0.5,
                      ),
                    ),
                  ),
                ],
              ),
              Spacing.y(3),
              Expanded(
                child: SlideInFromBottomAnimation(
                  delay: 200,
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _PolicySection(
                          title: 'Last Updated',
                          content: 'May 09, 2026',
                          isDark: isDark,
                        ),
                        _PolicySection(
                          title: '1. Local Processing',
                          content:
                              'At ClipSqueeze, your privacy is our top priority. All video compression and processing happen locally on your device. We do NOT upload your videos or data to any external servers.',
                          isDark: isDark,
                        ),
                        _PolicySection(
                          title: '2. Permissions',
                          content:
                              'The app requires access to your Media Gallery to read the videos you select for compression and to save the processed results back to your device. We do not access any other private data.',
                          isDark: isDark,
                        ),
                        _PolicySection(
                          title: '3. Data Security',
                          content:
                              'Since all processing is local, your files never leave your phone. We do not collect personally identifiable information (PII) or track your personal activities.',
                          isDark: isDark,
                        ),
                        _PolicySection(
                          title: '4. Third-Party Services',
                          content:
                              'ClipSqueeze uses standard Flutter libraries and FFmpeg for video processing. No third-party analytics or advertising SDKs are currently integrated that collect your personal data.',
                          isDark: isDark,
                        ),
                        _PolicySection(
                          title: '5. Contact Us',
                          content:
                              'If you have any questions about this Privacy Policy, feel free to contact us through our official support channels.',
                          isDark: isDark,
                        ),
                        Spacing.y(5),
                        Center(
                          child: Text(
                            '© 2026 TechForCheck. All Rights Reserved.',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: SizeConfig.textMultiplier * 1.2,
                              color: AppColors.textMuted,
                            ),
                          ),
                        ),
                        Spacing.y(3),
                      ],
                    ),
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

class _PolicySection extends StatelessWidget {
  final String title;
  final String content;
  final bool isDark;

  const _PolicySection({
    required this.title,
    required this.content,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: SizeConfig.heightMultiplier * 3),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: SizeConfig.textMultiplier * 1.8,
              fontWeight: FontWeight.w600,
              color: AppColors.primary,
            ),
          ),
          Spacing.y(1),
          Text(
            content,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: SizeConfig.textMultiplier * 1.5,
              color: isDark ? AppColors.textLight : AppColors.textSecondary,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}
