import 'package:scrollview_observer/scrollview_observer.dart';

import 'package:hydit/utils/utils.dart';
import 'package:hydit/reactive/file_store.dart';

import 'getx/ui.dart';
import 'getx/gesture.dart';
import 'getx/sheet.dart';
import 'getx/video.dart';
import 'getx/page.dart';


class ViewerDependencies({
  required final FileStore files,
  required final int index,
  final GridObserverController? grid,
}) implements Dependencies {
  //
  final tag = 'Viewer'.unique();

  final page = PageGetxController(
    files: files,
    initial: index,
    grid: grid,
  );

  final sheet = SheetController();

  final gesture = GestureController();

  late final ui = UiController(tag: tag);

  late final video = VideoGetxController(tag: tag);

  @override
  List<Dependency> get entries => [
    Put(page, tag: tag),
    Put(sheet, tag: tag),
    Put(gesture, tag: tag),
    Put(ui, tag: tag),
    LazyPut(() => video, tag: tag),
  ];
}
