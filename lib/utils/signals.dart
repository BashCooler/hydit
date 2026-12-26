import 'dart:developer';

import 'package:get/get.dart';
import 'package:signals/signals_flutter.dart';


mixin SignalsLifecycle on GetxController {
  //
  final _signals = <FlutterSignal>[];

  FlutterSignal<T> useSignal<T>(T value) {
    final s = signal(value);
    _signals.add(s);
    return s;
  }

  @override
  void onClose() {
    for (final signal in _signals) {
      log('signal disposed: [${signal.globalId}|${signal.name}]');
      signal.dispose();
    }
    assert(_signals.every((e) => e.disposed), 'Signal is not disposed');
    super.onClose();
  }
}
