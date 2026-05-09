import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:clip_squeeze/animations/fade_in_widget.dart';
import 'package:clip_squeeze/animations/slide_in_bottom_widget.dart';
import 'package:clip_squeeze/constants/app_colors.dart';
import 'package:clip_squeeze/constants/app_dimens.dart';
import 'package:clip_squeeze/providers/video_provider.dart';
import 'package:clip_squeeze/screens/preview/components/preview_meta_row.dart';
import 'package:clip_squeeze/screens/preview/components/preview_thumbnail.dart';
import 'package:clip_squeeze/screens/settings/compression_settings_screen.dart';
import 'package:clip_squeeze/utils/nav.dart';
import 'package:clip_squeeze/utils/size_config.dart';
import 'package:clip_squeeze/utils/spacing.dart';
import 'package:clip_squeeze/widgets/custom_back_button.dart';
import 'package:clip_squeeze/widgets/custom_button.dart';

class VideoPreviewScreen extends StatelessWidget {
  const VideoPreviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final videoProvider = context.watch<VideoProvider>();
    final video = videoProvider.video;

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
                      'Video Preview',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: SizeConfig.textMultiplier * 2.2,
                        fontWeight: FontWeight.w600,
                        color: Theme.of(context).textTheme.bodyLarge?.color,
                      ),
                    ),
                  ),
                ],
              ),
              Spacing.y(3),
              if (video != null) ...[
                PreviewThumbnail(thumbnailPath: videoProvider.thumbnailPath),
                Spacing.y(3),
                FadeInWidget(
                  delay: 150,
                  child: Text(
                    video.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: SizeConfig.textMultiplier * 1.7,
                      fontWeight: FontWeight.w600,
                      color: Theme.of(context).textTheme.bodyLarge?.color,
                    ),
                  ),
                ),
                Spacing.y(2),
                PreviewMetaRow(video: video),
                Spacing.y(3),
                FadeInWidget(
                  delay: 350,
                  child: Container(
                    width: double.infinity,
                    padding: Spacing.all(4),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withOpacity(0.07),
                      borderRadius: BorderRadius.circular(AppDimens.radiusXL),
                      border: Border.all(
                        color: AppColors.primary.withOpacity(0.15),
                        width: 1,
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.info_outline_rounded,
                          color: AppColors.primary,
                          size: SizeConfig.widthMultiplier * 5,
                        ),
                        Spacing.x(3),
                        Expanded(
                          child: Text(
                            'Choose a compression preset on the next screen to reduce your video size.',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: SizeConfig.textMultiplier * 1.35,
                              color: AppColors.primary,
                              height: 1.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
              const Spacer(),
              SlideInFromBottomAnimation(
                duration: const Duration(milliseconds: 500),
                delay: 400,
                child: CustomButton(
                  title: 'Continue',
                  onPressed: () => Nav.to(const CompressionSettingsScreen()),
                  suffix: const Icon(
                    Icons.arrow_forward_ios_rounded,
                    color: Colors.white,
                    size: 16,
                  ),
                ),
              ),
              Spacing.y(3),
            ],
          ),
        ),
      ),
    );
  }
}
