import 'package:hydit/utils/utils.dart';
import 'package:hydit/reactive/file.dart';
import 'package:hydit/features/viewer/getx/page.dart';
import 'package:hydit/features/search/getx/tag_search.dart';

import 'getx/base.dart';
import 'getx/batch.dart';
import 'getx/single.dart';


class EditorDependencies({
  required final TagManager manager,
}) implements Dependencies {
  //
  final tag = 'Editor'.unique();

  final search = TagSearchController();

  factory paged({
    required PageGetxController page,
    String? service,
  }) {
    final manager = PagedTagManager(page: page, service: service);
    return .new(manager: manager);
  }

  factory batch({
    required List<HydrusFile> files,
  }) {
    final manager = BatchTagManager(files: files);
    return .new(manager: manager);
  }

  @override
  List<Dependency> get entries => [
    Put(search, tag: tag),
    Put(manager, tag: tag),
  ];
}
