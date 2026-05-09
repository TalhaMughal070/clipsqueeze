import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:clip_squeeze/animations/fade_in_widget.dart';
import 'package:clip_squeeze/animations/slide_in_bottom_widget.dart';
import 'package:clip_squeeze/animations/staggered_list_animation.dart';
import 'package:clip_squeeze/models/compression_preset.dart';
import 'package:clip_squeeze/providers/compression_provider.dart';
import 'package:clip_squeeze/providers/video_provider.dart';
import 'package:clip_squeeze/screens/processing/processing_screen.dart';
import 'package:clip_squeeze/screens/settings/components/estimated_size_card.dart';
import 'package:clip_squeeze/screens/settings/components/preset_card.dart';
import 'package:clip_squeeze/utils/nav.dart';
import 'package:clip_squeeze/utils/size_config.dart';
import 'package:clip_squeeze/utils/spacing.dart';
import 'package:clip_squeeze/widgets/custom_back_button.dart';
import 'package:clip_squeeze/widgets/custom_button.dart';

class CompressionSettingsScreen extends StatelessWidget {
  const CompressionSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final compressionProvider = context.watch<CompressionProvider>();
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
                      'Choose Quality',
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
              Spacing.y(1),
              FadeInWidget(
                delay: 150,
                child: Padding(
                  padding: EdgeInsets.only(left: SizeConfig.widthMultiplier * 15),
                  child: Text(
                    'Select compression preset',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: SizeConfig.textMultiplier * 1.4,
                      color: Theme.of(context).textTheme.bodyMedium?.color,
                    ),
                  ),
                ),
              ),
              Spacing.y(3),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      ...List.generate(CompressionPreset.all.length, (i) {
                        final preset = CompressionPreset.all[i];
                        return Padding(
                          padding: EdgeInsets.only(
                            bottom: SizeConfig.heightMultiplier * 1.5,
                          ),
                          child: StaggeredListAnimation(
                            index: i,
                            baseDelay: 0.1,
                            child: PresetCard(
                              preset: preset,
                              isSelected: compressionProvider.selectedPreset.type ==
                                  preset.type,
                              onTap: () =>
                                  compressionProvider.selectPreset(preset),
                            ),
                          ),
                        );
                      }),
                      Spacing.y(2),
                      if (video != null)
                        EstimatedSizeCard(
                          originalSizeBytes: video.sizeBytes,
                          preset: compressionProvider.selectedPreset,
                        ),
                    ],
                  ),
                ),
              ),
              Spacing.y(2),
              SlideInFromBottomAnimation(
                duration: const Duration(milliseconds: 500),
                delay: 400,
                child: CustomButton(
                  title: 'Start Compression',
                  onPressed: () => Nav.to(const ProcessingScreen()),
                  prefix: const Icon(
                    Icons.compress_rounded,
                    color: Colors.white,
                    size: 20,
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
