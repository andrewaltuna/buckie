import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class NavigationHelper {
  const NavigationHelper._();

  static const _transitionDuration = Duration(milliseconds: 150);

  static CustomTransitionPage pageWithDefaultTransition<T>({
    required GoRouterState state,
    required Widget child,
  }) {
    return CustomTransitionPage<T>(
      key: state.pageKey,
      transitionDuration: _transitionDuration,
      reverseTransitionDuration: _transitionDuration,
      transitionsBuilder: (context, animation, secondaryAnimation, child) =>
          FadeTransition(opacity: animation, child: child),
      child: child,
    );
  }

  // TODO: fix implementation
  static CustomTransitionPage pageWithSlidingTransition<T>({
    required GoRouterState state,
    required Widget child,
  }) {
    return CustomTransitionPage<T>(
      key: state.pageKey,
      transitionDuration: _transitionDuration,
      reverseTransitionDuration: _transitionDuration,
      transitionsBuilder: (context, animation, secondaryAnimation, child) =>
          SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(1.0, 0.0),
          end: Offset.zero,
        ).animate(animation),
        child: child,
      ),
      child: child,
    );
  }
}
