import 'package:flutter/material.dart';
import 'package:clip_squeeze/animations/slide_in_bottom_widget.dart';
import 'package:clip_squeeze/constants/app_colors.dart';
import 'package:clip_squeeze/utils/size_config.dart';
import 'package:clip_squeeze/utils/spacing.dart';
import 'package:clip_squeeze/widgets/custom_button.dart';

class ResultActionButtons extends StatelessWidget {
  final bool isSaving;
  final bool isSharing;
  final VoidCallback onShare;
  final VoidCallback onSave;
  final VoidCallback onCompressAnother;

  const ResultActionButtons({
    super.key,
    required this.isSaving,
    required this.isSharing,
    required this.onShare,
    required this.onSave,
    required this.onCompressAnother,
  });

  @override
  Widget build(BuildContext context) {
    return SlideInFromBottomAnimation(
      duration: const Duration(milliseconds: 550),
      delay: 600,
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: CustomButton(
                  title: 'Share',
                  onPressed: onShare,
                  isLoading: isSharing,
                  prefix: const Icon(
                    Icons.share_rounded,
                    color: Colors.white,
                    size: 18,
                  ),
                  gradient: const [AppColors.primary, AppColors.primaryDark],
                ),
              ),
              Spacing.x(3),
              Expanded(
                child: CustomButton(
                  title: 'Save',
                  onPressed: onSave,
                  isLoading: isSaving,
                  prefix: const Icon(
                    Icons.save_alt_rounded,
                    color: Colors.white,
                    size: 18,
                  ),
                  gradient: const [AppColors.accent, AppColors.accentDark],
                ),
              ),
            ],
          ),
          Spacing.y(2),
          CustomButton(
            title: 'Compress Another Video',
            onPressed: onCompressAnother,
            isBorder: true,
            prefix: Icon(
              Icons.add_rounded,
              color: AppColors.primary,
              size: SizeConfig.widthMultiplier * 5,
            ),
          ),
        ],
      ),
    );
  }
}
