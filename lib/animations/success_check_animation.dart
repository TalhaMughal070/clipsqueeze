import 'package:flutter/material.dart';
import 'package:clip_squeeze/constants/app_colors.dart';
import 'package:clip_squeeze/utils/size_config.dart';

class SuccessCheckAnimation extends StatefulWidget {
  final double size;
  final int delay;

  const SuccessCheckAnimation({
    super.key,
    this.size = 80,
    this.delay = 0,
  });

  @override
  State<SuccessCheckAnimation> createState() => _SuccessCheckAnimationState();
}

class _SuccessCheckAnimationState extends State<SuccessCheckAnimation>
    with TickerProviderStateMixin {
  late AnimationController _circleController;
  late AnimationController _checkController;
  late Animation<double> _circleScale;
  late Animation<double> _circleOpacity;
  late Animation<double> _checkProgress;

  @override
  void initState() {
    super.initState();
    _circleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _checkController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );

    _circleScale = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _circleController, curve: Curves.easeOutBack),
    );
    _circleOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _circleController, curve: Curves.easeIn),
    );
    _checkProgress = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _checkController, curve: Curves.easeOut),
    );

    Future.delayed(Duration(milliseconds: widget.delay), () async {
      if (!mounted) return;
      await _circleController.forward();
      if (!mounted) return;
      await _checkController.forward();
    });
  }

  @override
  void dispose() {
    _circleController.dispose();
    _checkController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = SizeConfig.widthMultiplier * 22;
    return AnimatedBuilder(
      animation: Listenable.merge([_circleController, _checkController]),
      builder: (context, child) {
        return Opacity(
          opacity: _circleOpacity.value,
          child: Transform.scale(
            scale: _circleScale.value,
            child: Container(
              width: size,
              height: size,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: const LinearGradient(
                  colors: [AppColors.accent, AppColors.primary],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.accent.withOpacity(0.4),
                    blurRadius: 24,
                    spreadRadius: 0,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: CustomPaint(
                painter: _CheckPainter(progress: _checkProgress.value),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _CheckPainter extends CustomPainter {
  final double progress;

  _CheckPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.07
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final center = Offset(size.width / 2, size.height / 2);
    final checkStart = Offset(center.dx - size.width * 0.18, center.dy);
    final checkMid =
        Offset(center.dx - size.width * 0.02, center.dy + size.height * 0.15);
    final checkEnd =
        Offset(center.dx + size.width * 0.22, center.dy - size.height * 0.15);

    final path = Path();
    path.moveTo(checkStart.dx, checkStart.dy);
    path.lineTo(checkMid.dx, checkMid.dy);
    path.lineTo(checkEnd.dx, checkEnd.dy);

    final pathMetrics = path.computeMetrics();
    for (final metric in pathMetrics) {
      final extractPath = metric.extractPath(0, metric.length * progress);
      canvas.drawPath(extractPath, paint);
    }
  }

  @override
  bool shouldRepaint(_CheckPainter oldDelegate) =>
      oldDelegate.progress != progress;
}
