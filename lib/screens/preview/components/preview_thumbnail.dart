import 'dart:io';
import 'package:flutter/material.dart';
import 'package:clip_squeeze/animations/popup_animation.dart';
import 'package:clip_squeeze/constants/app_colors.dart';
import 'package:clip_squeeze/constants/app_dimens.dart';
import 'package:clip_squeeze/utils/size_config.dart';

class PreviewThumbnail extends StatelessWidget {
  final String? thumbnailPath;

  const PreviewThumbnail({super.key, required this.thumbnailPath});

  @override
  Widget build(BuildContext context) {
    return PopupAnimation(
      delay: 100,
      duration: const Duration(milliseconds: 550),
      startScale: 0.85,
      child: Container(
        width: double.infinity,
        height: SizeConfig.heightMultiplier * 32,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppDimens.radiusXXL),
          color: AppColors.darkSurface,
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withOpacity(0.15),
              blurRadius: 24,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: thumbnailPath != null
            ? Image.file(
                File(thumbnailPath!),
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => _placeholder(),
              )
            : _placeholder(),
      ),
    );
  }

  Widget _placeholder() {
    return Container(
      decoration: const BoxDecoration(
        gradient: AppColors.heroGradient,
      ),
      child: const Center(
        child: Icon(
          Icons.video_file_rounded,
          color: Colors.white,
          size: 64,
        ),
      ),
    );
  }
}
