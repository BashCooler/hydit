import 'package:get/get.dart';
import 'package:flutter/material.dart';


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

  static void back<T>([T? result]) {
    if (canPop) _navigator.pop<T>(result);
  }
}
