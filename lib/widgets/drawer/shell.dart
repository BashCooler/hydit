import 'package:get/get.dart';
import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import 'package:niku/namespace.dart' as n;
import 'package:flutter_inner_drawer/inner_drawer.dart';

import 'package:hydit/utils/utils.dart';


class AppShell extends StatefulWidget {
  final Widget? sidebar;
  final bool Function()? dialog;
  final GlobalKey<InnerDrawerState> drawerKey;
  final Widget child;

  const AppShell({
    super.key,
    this.dialog,
    this.sidebar,
    required this.drawerKey,
    required this.child,
  });

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  bool drawerOpened = false;

  void handlePop(bool didPop, Object? result) {
    if (didPop) return;

    if (drawerOpened) {
      widget.drawerKey.currentState?.toggle();
      return;
    }

    if (widget.dialog?.call() ?? true) {
      AppRouter.dialog(
        AppPopDialog(),
        transitionDuration: const Duration(milliseconds: 150),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: handlePop,
      child: InnerDrawer(
        key: widget.drawerKey,
        onTapClose: true,
        swipeChild: true,
        rightAnimationType: .quadratic,
        innerDrawerCallback: (opened, _) {
          drawerOpened = opened;
        },
        scaffold: widget.child,
        rightChild: widget.sidebar,
      ),
    );
  }
}


class AppPopDialog extends StatelessWidget {
  const AppPopDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      actionsAlignment: .center,
      icon: const Icon(Icons.close),
      title: 'Close application?'.n,
      actions: [
        n.Button('No'.n)
          ..onPressed = AppRouter.pop,
        n.Button('Yes'.n)
          ..onPressed = SystemNavigator.pop,
      ],
    );
  }
}
