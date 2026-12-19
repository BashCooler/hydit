import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import 'package:hydit/widgets/tag.dart';
import 'package:hydit/entities/tag.dart';

import '../getx/base.dart';


class const EditorTagList({
  super.key,
  required final TagManager manager,
}) extends HookWidget {
  //
  @override
  Widget build(BuildContext context) {
    final scroll = useScrollController();

    return Expanded(
      child: Obx(
        () => GenericListView(
          items: manager.tags,
          scrollController: scroll,
          reverse: true,
          itemBuilder: (context, tag) {
            return EditorTagTile(tag: tag, manager: manager);
          },
        ),
      ),
    );
  }
}


class const EditorTagTile({
  super.key,
  required final Tag tag,
  required final TagManager manager,
}) extends StatelessWidget {
  //
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      //
      final ideal = manager.ideal(tag);

      return TagTile(
        tag: tag,
        ideal: ideal,
        background: manager.state(tag).background,
        onTap: manager.toggle,
        onLongPress: Tag.toClipboard,
        contentPadding: const .fromLTRB(16, 0, 4, 0),
        trailing: Row(
          mainAxisSize: .min,
          spacing: 8,
          children: [
            if (manager.files.length > 1)
              TagCount(
                tag: tag,
                count: manager.count(tag),
              ),

            TagTilePopup(
              tag: tag,
              ancestors: manager.ancestors(tag),
              ideal: ideal,
            ),
          ],
        ),
      );
    });
  }
}

