import 'package:flutter/material.dart';
import 'package:clip_squeeze/animations/zoom_tap_widget.dart';
import 'package:clip_squeeze/constants/app_colors.dart';
import 'package:clip_squeeze/utils/size_config.dart';

class CustomBackButton extends StatelessWidget {
  final VoidCallback? onTap;

  const CustomBackButton({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    return ZoomTapWidget(
      onTap: onTap ?? () => Navigator.pop(context),
      child: Container(
        width: SizeConfig.widthMultiplier * 10,
        height: SizeConfig.widthMultiplier * 10,
        decoration: BoxDecoration(
          color: Theme.of(context).cardTheme.color,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 10,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Icon(
          Icons.arrow_back_ios_new_rounded,
          size: SizeConfig.widthMultiplier * 4.5,
          color: AppColors.primary,
        ),
      ),
    );
  }
}
