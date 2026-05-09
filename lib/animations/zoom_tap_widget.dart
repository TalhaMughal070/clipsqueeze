import 'package:flutter/material.dart';

class ZoomTapWidget extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  final Duration duration;
  final double scale;

  const ZoomTapWidget({
    super.key,
    required this.child,
    this.onTap,
    this.duration = const Duration(milliseconds: 120),
    this.scale = 0.95,
  });

  @override
  State<ZoomTapWidget> createState() => _ZoomTapWidgetState();
}

class _ZoomTapWidgetState extends State<ZoomTapWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
      reverseDuration: widget.duration,
      lowerBound: widget.scale,
      upperBound: 1.0,
    );
    _controller.value = 1.0;
    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
      reverseCurve: Curves.easeIn,
    );
  }

  void _onTapDown(TapDownDetails details) {
    if (widget.onTap != null) _controller.reverse();
  }

  void _onTapUp(TapUpDetails details) {
    if (widget.onTap != null) _controller.forward();
  }

  void _onTapCancel() {
    if (widget.onTap != null) _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      onTapDown: _onTapDown,
      onTapUp: _onTapUp,
      onTapCancel: _onTapCancel,
      child: ScaleTransition(scale: _animation, child: widget.child),
    );
  }
}
