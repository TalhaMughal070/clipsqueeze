import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:clip_squeeze/animations/fade_in_widget.dart';
import 'package:clip_squeeze/animations/slide_in_bottom_widget.dart';
import 'package:clip_squeeze/constants/app_colors.dart';
import 'package:clip_squeeze/constants/app_dimens.dart';
import 'package:clip_squeeze/constants/app_text_styles.dart';
import 'package:clip_squeeze/providers/compression_provider.dart';
import 'package:clip_squeeze/providers/video_provider.dart';
import 'package:clip_squeeze/screens/processing/components/processing_animation.dart';
import 'package:clip_squeeze/screens/processing/components/processing_progress_bar.dart';
import 'package:clip_squeeze/screens/result/result_screen.dart';
import 'package:clip_squeeze/utils/nav.dart';
import 'package:clip_squeeze/utils/size_config.dart';
import 'package:clip_squeeze/utils/spacing.dart';
import 'package:clip_squeeze/widgets/app_snackbar.dart';

class ProcessingScreen extends StatefulWidget {
  const ProcessingScreen({super.key});

  @override
  State<ProcessingScreen> createState() => _ProcessingScreenState();
}

class _ProcessingScreenState extends State<ProcessingScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _startCompression());
  }

  Future<void> _startCompression() async {
    final compressionProvider = context.read<CompressionProvider>();
    final videoProvider = context.read<VideoProvider>();
    final video = videoProvider.video;

    if (video == null) return;

    AppSnackBar.showLoading(context, 'Compressing video...');

    final success = await compressionProvider.compress(video);

    if (!mounted) return;

    if (success) {
      AppSnackBar.showSuccess(context, 'Compression completed! 🎉');
      await Future.delayed(const Duration(milliseconds: 600));
      if (!mounted) return;
      Nav.off(const ResultScreen());
    } else {
      AppSnackBar.showError(
        context,
        compressionProvider.errorMessage ?? 'Compression failed',
      );
      await Future.delayed(const Duration(milliseconds: 1500));
      if (!mounted) return;
      Nav.back();
    }
  }

  @override
  Widget build(BuildContext context) {
    final compressionProvider = context.watch<CompressionProvider>();
    final progress = compressionProvider.progress;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        // Block back navigation during compression
      },
      child: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: SizeConfig.widthMultiplier * 5,
            ),
            child: Column(
              children: [
                Spacing.y(4),
                FadeInWidget(
                  delay: 0,
                  child: Text(
                    'Processing...',
                    style: AppTextStyles.screenTitle.copyWith(
                      color: Theme.of(context).textTheme.bodyLarge?.color,
                    ),
                  ),
                ),
                FadeInWidget(
                  delay: 100,
                  child: Text(
                    'Please wait, this may take a moment',
                    style: AppTextStyles.subtitle.copyWith(
                      color: Theme.of(context).textTheme.bodyMedium?.color,
                    ),
                  ),
                ),
                const Spacer(),
                ProcessingAnimation(progress: progress),
                const Spacer(),
                SlideInFromBottomAnimation(
                  duration: const Duration(milliseconds: 600),
                  delay: 300,
                  child: Column(
                    children: [
                      ProcessingProgressBar(
                        progress: progress,
                        statusText: 'Compressing video...',
                      ),
                      Spacing.y(3),
                      Container(
                        width: double.infinity,
                        padding: Spacing.all(4),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withOpacity(0.07),
                          borderRadius: BorderRadius.circular(AppDimens.radiusXL),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.lock_outline_rounded,
                              color: AppColors.primary,
                              size: SizeConfig.widthMultiplier * 5,
                            ),
                            Spacing.x(3),
                            Expanded(
                              child: Text(
                                'Processing in the background. Do not close the app.',
                                style: AppTextStyles.infoText,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Spacing.y(4),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
