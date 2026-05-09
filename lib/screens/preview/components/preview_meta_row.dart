import 'package:flutter/material.dart';
import 'package:clip_squeeze/animations/slide_in_bottom_widget.dart';
import 'package:clip_squeeze/constants/app_colors.dart';
import 'package:clip_squeeze/models/video_model.dart';
import 'package:clip_squeeze/utils/duration_formatter.dart';
import 'package:clip_squeeze/utils/file_size_formatter.dart';
import 'package:clip_squeeze/utils/spacing.dart';
import 'package:clip_squeeze/widgets/video_meta_chip.dart';

class PreviewMetaRow extends StatelessWidget {
  final VideoModel video;

  const PreviewMetaRow({super.key, required this.video});

  @override
  Widget build(BuildContext context) {
    return SlideInFromBottomAnimation(
      duration: const Duration(milliseconds: 500),
      delay: 200,
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          VideoMetaChip(
            icon: Icons.storage_rounded,
            label: FileSizeFormatter.format(video.sizeBytes),
            color: AppColors.primary,
          ),
          VideoMetaChip(
            icon: Icons.timer_rounded,
            label: DurationFormatter.format(video.duration),
            color: AppColors.accent,
          ),
          VideoMetaChip(
            icon: Icons.aspect_ratio_rounded,
            label: video.resolution,
            color: AppColors.info,
          ),
        ],
      ),
    );
  }
}
