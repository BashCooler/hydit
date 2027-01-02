import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:full_swipe_back_gesture/full_swipe_back_gesture.dart';


enum AppTransition {
  rightToLeft,
  fadeIn,
}


abstract final class AppRouter {
  /// The state for a [Navigator] widget.
  static final navigatorKey = GlobalKey<NavigatorState>();

  static NavigatorState get _navigator {
    final navigator = navigatorKey.currentState;

    if (navigator == null) {
      throw StateError('Navigator is not initialized');
    }

    return navigator;
  }

  static Future<T?> push<T>(Widget Function() builder, {
    AppTransition transition = .rightToLeft,
    Curve curve = Curves.easeInOutCubic,
    Duration transitionDuration = const Duration(milliseconds: 300),
    Duration? reverseTransitionDuration,
    void Function()? onPush,
    void Function()? onPop,
  }) {
    reverseTransitionDuration ??= transitionDuration;

    Route<T>? route = transition != .rightToLeft
        ? null
        : BackSwipePageRoute(
            builder: (_) => builder(),
            transitionDuration: transitionDuration,
            reverseTransitionDuration: reverseTransitionDuration,
            pushCurve: curve,
            popCurve: curve,
          );

    route ??= PageRouteBuilder<T>(
      pageBuilder: (_, _, _) => builder(),
      transitionDuration: transitionDuration,
      reverseTransitionDuration: reverseTransitionDuration,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        //
        final curved = CurvedAnimation(
          parent: animation,
          curve: curve,
          reverseCurve: curve,
        );

        return switch (transition) {
          .fadeIn => FadeTransition(
            opacity: curved,
            child: child,
          ),
          _ => throw UnimplementedError(),
        };
      },
    );

    onPush?.call();

    try {
      return _navigator.push<T>(route);
    } finally {
      onPop?.call();
    }
  }

  static Future<T?>? to<T>(dynamic page, {
    bool opaque = false,
    Transition? transition,
    Curve curve = Curves.easeInOutCubic,
    Bindings? binding,
    dynamic arguments,
    void Function()? onOpen,
    void Function()? onClose,
  }) async {
    onOpen?.call();
    try {
      return await Get.to<T>(
        page,
        opaque: opaque,
        transition: transition,
        curve: curve,
        arguments: arguments,
        binding: binding,
      );
    } finally {
      onClose?.call();
    }
  }

  static bool get canPop => _navigator.canPop();

  static void pop<T>([T? result]) {
    if (canPop) _navigator.pop<T>(result);
  }
  
  static void popUntil(bool Function(Route<dynamic>) predicate) =>
      _navigator.popUntil(predicate);

  static Future<T?> dialog<T>(Widget widget, {
    Duration transitionDuration = const Duration(microseconds: 150),
    bool barrierDismissible = true,
  }) {
    return Get.dialog(
      widget,
      transitionDuration: transitionDuration,
      barrierDismissible: barrierDismissible,
      navigatorKey: navigatorKey,
    );
  }
}
