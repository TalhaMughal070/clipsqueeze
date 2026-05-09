import 'package:flutter/material.dart';

/// Global navigation helper for ClipSqueeze
class Nav {
  Nav._();

  static final GlobalKey<NavigatorState> key = GlobalKey<NavigatorState>();

  static BuildContext get context => key.currentState!.context;

  static Future<T?> to<T>(Widget page) => Navigator.push<T>(
        key.currentState!.context,
        _buildRoute(page) as Route<T>,
      );

  static Future<T?> off<T>(Widget page) => Navigator.pushReplacement<T, T>(
        key.currentState!.context,
        _buildRoute(page) as Route<T>,
      );

  static void offAll(Widget page, [BuildContext? ctx]) {
    final effectiveContext = ctx ?? key.currentState?.context;
    if (effectiveContext == null) return;
    if (Navigator.canPop(effectiveContext)) {
      Navigator.pushAndRemoveUntil(
        effectiveContext,
        _buildRoute(page),
        (route) => false,
      );
    } else {
      off(page);
    }
  }

  static void back([dynamic result]) =>
      Navigator.pop(key.currentState!.context, result);

  static PageRouteBuilder _buildRoute(Widget page) => PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) => page,
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          const begin = Offset(1.0, 0.0);
          const end = Offset.zero;
          final tween = Tween(
            begin: begin,
            end: end,
          ).chain(CurveTween(curve: Curves.easeInOutCubic));
          return SlideTransition(position: animation.drive(tween), child: child);
        },
        transitionDuration: const Duration(milliseconds: 320),
      );
}
