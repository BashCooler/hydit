import 'package:get/get.dart';
import 'package:flutter_hooks/flutter_hooks.dart';


T useDisposable<T>(T Function() valueBuilder, void Function(T value) dispose, [
  List<Object?> keys = const <Object>[],
]) {
  final instance = useMemoized(valueBuilder, keys);
  useEffect(() => () => dispose(instance), [instance]);
  return instance;
}


T useGetxController<T extends GetxController>(T Function() valueBuilder, [
  List<Object?> keys = const <Object>[],
]) {
  final instance = useMemoized(valueBuilder, keys);
  useEffect(() => () => instance.onClose(), [instance]);
  return instance;
}
