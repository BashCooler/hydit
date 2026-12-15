import 'package:get/get.dart';
import 'package:flutter/material.dart';


S? maybeFind<S>({String? tag}) =>
    Get.isRegistered<S>(tag: tag) ? Get.find<S>(tag: tag) : null;


Future<T?>? to<T>(dynamic page, {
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


abstract interface class Dependency {
  void put();

  void delete();
}


class Put<T>(final T dependency, {
  final String? tag,
}) implements Dependency {
  @override
  void put() => Get.put<T>(dependency, tag: tag);

  /// Get manages delete automatically.
  @override
  void delete() {
    // Get.delete<T>(tag: tag);
  }
}


class LazyPut<T>(final T Function() dependency, {
  final String? tag,
}) implements Dependency {
  @override
  void put() => Get.lazyPut<T>(dependency, tag: tag);

  /// Get manages delete automatically.
  @override
  void delete() {
    // Get.delete<T>(tag: tag);
  }
}


abstract interface class Dependencies {
  abstract final List<Dependency> entries;
}


class const DependencyScope<T extends Dependency>({
  super.key,
  required final Dependencies dependencies,
  required final Widget child,
}) extends StatefulWidget {
  @override
  State<DependencyScope> createState() => _DependencyScopeState();
}

class _DependencyScopeState extends State<DependencyScope> {
  @override
  void initState() {
    super.initState();
    for (final dependency in widget.dependencies.entries) {
      dependency.put();
    }
  }

  @override
  void dispose() {
    for (final dependency in widget.dependencies.entries) {
      dependency.delete();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

