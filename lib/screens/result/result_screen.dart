import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:clip_squeeze/animations/fade_in_widget.dart';
import 'package:clip_squeeze/animations/popup_animation.dart';
import 'package:clip_squeeze/animations/success_check_animation.dart';
import 'package:clip_squeeze/constants/app_colors.dart';
import 'package:clip_squeeze/providers/compression_provider.dart';
import 'package:clip_squeeze/providers/video_provider.dart';
import 'package:clip_squeeze/screens/home/home_screen.dart';
import 'package:clip_squeeze/screens/result/components/result_action_buttons.dart';
import 'package:clip_squeeze/screens/result/components/result_stats_row.dart';
import 'package:clip_squeeze/utils/nav.dart';
import 'package:clip_squeeze/utils/size_config.dart';
import 'package:clip_squeeze/utils/spacing.dart';
import 'package:clip_squeeze/widgets/app_snackbar.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  Future<void> _onSave(BuildContext context) async {
    final provider = context.read<CompressionProvider>();
    AppSnackBar.showLoading(context, 'Saving to gallery...');
    final success = await provider.saveToGallery();
    if (!context.mounted) return;
    if (success) {
      AppSnackBar.showSuccess(context, 'Video saved to ClipSqueeze album! ✅');
    } else {
      AppSnackBar.showError(context, 'Failed to save video');
    }
  }

  Future<void> _onShare(BuildContext context) async {
    final provider = context.read<CompressionProvider>();
    AppSnackBar.showInfo(context, 'Preparing to share...');
    await provider.shareVideo();
  }

  void _onCompressAnother(BuildContext context) {
    context.read<CompressionProvider>().reset();
    context.read<VideoProvider>().reset();
    Nav.offAll(const HomeScreen(), context);
  }

  @override
  Widget build(BuildContext context) {
    final compressionProvider = context.watch<CompressionProvider>();
    final result = compressionProvider.result;

    return PopScope(
      canPop: false,
      child: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: SizeConfig.widthMultiplier * 5,
            ),
            child: Column(
              children: [
                Spacing.y(4),
                PopupAnimation(
                  delay: 0,
                  duration: const Duration(milliseconds: 600),
                  startScale: 0.5,
                  child: const SuccessCheckAnimation(delay: 200),
                ),
                Spacing.y(3),
                FadeInWidget(
                  delay: 600,
                  child: Text(
                    'Done! 🎉',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: SizeConfig.textMultiplier * 3.2,
                      fontWeight: FontWeight.w700,
                      color: Theme.of(context).textTheme.bodyLarge?.color,
                      letterSpacing: -0.5,
                    ),
                  ),
                ),
                FadeInWidget(
                  delay: 700,
                  child: Text(
                    'Your video has been compressed successfully',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: SizeConfig.textMultiplier * 1.45,
                      color: AppColors.textMuted,
                    ),
                  ),
                ),
                Spacing.y(4),
                if (result != null) ResultStatsRow(result: result),
                const Spacer(),
                if (result != null)
                  ResultActionButtons(
                    isSaving: compressionProvider.isSaving,
                    isSharing: compressionProvider.isSharing,
                    onShare: () => _onShare(context),
                    onSave: () => _onSave(context),
                    onCompressAnother: () => _onCompressAnother(context),
                  ),
                Spacing.y(3),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
