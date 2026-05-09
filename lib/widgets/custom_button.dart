import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:clip_squeeze/animations/zoom_tap_widget.dart';
import 'package:clip_squeeze/constants/app_colors.dart';
import 'package:clip_squeeze/utils/size_config.dart';

/// Premium primary button with zoom tap animation
class CustomButton extends StatelessWidget {
  final String title;
  final VoidCallback onPressed;
  final Widget? prefix;
  final Widget? suffix;
  final Color? color;
  final Color? textColor;
  final bool isBorder;
  final Color? borderColor;
  final bool isLoading;
  final double? height;
  final double? width;
  final double? fontSize;
  final double? borderRadius;
  final List<Color>? gradient;

  const CustomButton({
    super.key,
    required this.title,
    required this.onPressed,
    this.prefix,
    this.suffix,
    this.color,
    this.textColor,
    this.isBorder = false,
    this.borderColor,
    this.isLoading = false,
    this.height,
    this.width,
    this.fontSize,
    this.borderRadius,
    this.gradient,
  });

  @override
  Widget build(BuildContext context) {
    return ZoomTapWidget(
      onTap: isLoading ? null : onPressed,
      child: Container(
        height: height ?? SizeConfig.heightMultiplier * 7,
        width: width ?? double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(borderRadius ?? 16),
          gradient: gradient != null
              ? LinearGradient(
                  colors: gradient!,
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                )
              : (!isBorder
                  ? const LinearGradient(
                      colors: [AppColors.primary, AppColors.primaryDark],
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                    )
                  : null),
          color: isBorder ? Colors.transparent : (gradient == null ? color : null),
          border: isBorder
              ? Border.all(color: borderColor ?? AppColors.primary, width: 1.5)
              : null,
          boxShadow: !isBorder
              ? [
                  BoxShadow(
                    color: (gradient != null ? gradient!.first : AppColors.primary)
                        .withOpacity(0.30),
                    blurRadius: 18,
                    offset: const Offset(0, 7),
                  ),
                ]
              : null,
        ),
        child: isLoading
            ? Center(
                child: SpinKitFadingFour(
                  color: textColor ?? Colors.white,
                  size: 22,
                ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (prefix != null) ...[
                    prefix!,
                    SizedBox(width: SizeConfig.widthMultiplier * 2),
                  ],
                  Text(
                    title,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: fontSize ?? SizeConfig.textMultiplier * 1.65,
                      fontWeight: FontWeight.w600,
                      color: isBorder
                          ? (textColor ?? AppColors.primary)
                          : (textColor ?? Colors.white),
                      letterSpacing: 0.3,
                    ),
                  ),
                  if (suffix != null) ...[
                    SizedBox(width: SizeConfig.widthMultiplier * 2),
                    suffix!,
                  ],
                ],
              ),
      ),
    );
  }
}
