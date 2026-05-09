import 'package:flutter/material.dart';
import 'package:clip_squeeze/constants/app_colors.dart';
import 'package:clip_squeeze/utils/size_config.dart';

enum SnackBarType { loading, success, error, info }

/// Global overlay snackbar system for ClipSqueeze
class AppSnackBar {
  AppSnackBar._();

  static void show(
    BuildContext context,
    String message, {
    SnackBarType type = SnackBarType.info,
    Duration duration = const Duration(seconds: 2),
  }) {
    final overlay = Overlay.of(context);
    late OverlayEntry entry;

    entry = OverlayEntry(
      builder: (_) => _SnackBarOverlay(
        message: message,
        type: type,
        duration: duration,
        onDismiss: () {
          if (entry.mounted) entry.remove();
        },
      ),
    );

    overlay.insert(entry);
  }

  static void showLoading(BuildContext context, String message) {
    show(context, message, type: SnackBarType.loading, duration: const Duration(seconds: 4));
  }

  static void showSuccess(BuildContext context, String message) {
    show(context, message, type: SnackBarType.success);
  }

  static void showError(BuildContext context, String message) {
    show(context, message, type: SnackBarType.error, duration: const Duration(seconds: 3));
  }

  static void showInfo(BuildContext context, String message) {
    show(context, message, type: SnackBarType.info);
  }
}

class _SnackBarOverlay extends StatefulWidget {
  final String message;
  final SnackBarType type;
  final VoidCallback onDismiss;
  final Duration duration;

  const _SnackBarOverlay({
    required this.message,
    required this.type,
    required this.onDismiss,
    required this.duration,
  });

  @override
  State<_SnackBarOverlay> createState() => _SnackBarOverlayState();
}

class _SnackBarOverlayState extends State<_SnackBarOverlay>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _opacity;
  late Animation<Offset> _slide;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 350),
    );

    _opacity = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );
    _slide = Tween<Offset>(
      begin: const Offset(0, 1.5),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
    );
    _scale = Tween<double>(begin: 0.85, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
    );

    _controller.forward();
    Future.delayed(widget.duration, () async {
      if (mounted) {
        await _controller.reverse();
        widget.onDismiss();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Color get _accentColor {
    switch (widget.type) {
      case SnackBarType.loading:
        return AppColors.info;
      case SnackBarType.success:
        return AppColors.accent;
      case SnackBarType.error:
        return AppColors.danger;
      case SnackBarType.info:
        return AppColors.primary;
    }
  }

  IconData get _icon {
    switch (widget.type) {
      case SnackBarType.loading:
        return Icons.hourglass_top_rounded;
      case SnackBarType.success:
        return Icons.check_circle_rounded;
      case SnackBarType.error:
        return Icons.error_rounded;
      case SnackBarType.info:
        return Icons.info_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: SizeConfig.heightMultiplier * 5,
      left: SizeConfig.widthMultiplier * 5,
      right: SizeConfig.widthMultiplier * 5,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (_, child) => Opacity(
          opacity: _opacity.value,
          child: SlideTransition(
            position: _slide,
            child: Transform.scale(
              scale: _scale.value,
              child: child,
            ),
          ),
        ),
        child: Material(
          color: Colors.transparent,
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: SizeConfig.widthMultiplier * 4.5,
              vertical: SizeConfig.heightMultiplier * 2,
            ),
            decoration: BoxDecoration(
              color: const Color(0xFF1A1A2E),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: _accentColor.withOpacity(0.3),
                width: 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.3),
                  blurRadius: 24,
                  offset: const Offset(0, 10),
                ),
                BoxShadow(
                  color: _accentColor.withOpacity(0.15),
                  blurRadius: 16,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  width: SizeConfig.widthMultiplier * 9,
                  height: SizeConfig.widthMultiplier * 9,
                  decoration: BoxDecoration(
                    color: _accentColor.withOpacity(0.15),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    _icon,
                    color: _accentColor,
                    size: SizeConfig.widthMultiplier * 5,
                  ),
                ),
                SizedBox(width: SizeConfig.widthMultiplier * 3.5),
                Expanded(
                  child: Text(
                    widget.message,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      color: Colors.white,
                      fontSize: SizeConfig.textMultiplier * 1.5,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
