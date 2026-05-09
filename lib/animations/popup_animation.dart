import 'package:flutter/material.dart';

class PopupAnimation extends StatefulWidget {
  final Widget child;
  final int delay;
  final Duration duration;
  final double startScale;

  const PopupAnimation({
    super.key,
    required this.child,
    required this.delay,
    this.duration = const Duration(milliseconds: 500),
    this.startScale = 0,
  });

  @override
  State<PopupAnimation> createState() => _PopupAnimationState();
}

class _PopupAnimationState extends State<PopupAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration);
    _scaleAnimation =
        Tween<double>(begin: widget.startScale, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeOutBack,
      ),
    );
    _startAnimation();
  }

  void _startAnimation() async {
    await Future.delayed(Duration(milliseconds: widget.delay));
    if (mounted) _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ClipRect(
      clipBehavior: Clip.none,
      child: AnimatedBuilder(
        animation: _scaleAnimation,
        builder: (context, child) {
          return Transform.scale(
            scale: _scaleAnimation.value,
            alignment: Alignment.center,
            child: widget.child,
          );
        },
      ),
    );
  }
}
