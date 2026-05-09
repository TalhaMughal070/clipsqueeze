import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:clip_squeeze/providers/compression_provider.dart';
import 'package:clip_squeeze/providers/video_provider.dart';
import 'package:clip_squeeze/screens/home/components/home_feature_row.dart';
import 'package:clip_squeeze/screens/home/components/home_header.dart';
import 'package:clip_squeeze/screens/home/components/home_hero_card.dart';
import 'package:clip_squeeze/screens/home/components/home_more_tools_card.dart';
import 'package:clip_squeeze/screens/preview/video_preview_screen.dart';
import 'package:clip_squeeze/utils/nav.dart';
import 'package:clip_squeeze/utils/spacing.dart';
import 'package:clip_squeeze/widgets/app_snackbar.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  Future<void> _onSelectVideo(BuildContext context) async {
    final videoProvider = context.read<VideoProvider>();
    final compressionProvider = context.read<CompressionProvider>();

    compressionProvider.reset();
    AppSnackBar.showInfo(context, 'Loading video from gallery...');

    final picked = await videoProvider.pickVideo();
    if (!context.mounted) return;

    if (picked) {
      Nav.to(const VideoPreviewScreen());
    } else {
      AppSnackBar.showError(context, 'No video selected');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: MediaQuery.of(context).size.width * 0.05,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Spacing.y(3),
              const HomeHeader(),
              Spacing.y(4),
              HomeHeroCard(
                onSelectVideo: () => _onSelectVideo(context),
              ),
              Spacing.y(3),
              const HomeFeatureRow(),
              Spacing.y(3),
              const HomeMoreToolsCard(),
              Spacing.y(4),
            ],
          ),
        ),
      ),
    );
  }
}
