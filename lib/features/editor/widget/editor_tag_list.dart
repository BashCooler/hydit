import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import 'package:hydit/widgets/tag.dart';
import 'package:hydit/entities/tag.dart';

import '../getx/base.dart';


class EditorTagList extends HookWidget {
  final String tag;
  final List<Tag> tags;

  const EditorTagList({super.key, required this.tag, required this.tags});

  TagManager get manager => Get.find(tag: tag);

  @override
  Widget build(BuildContext context) {
    final scroll = useScrollController();

    return Expanded(
      child: GenericListView(
        items: tags,
        scrollController: scroll,
        reverse: true,
        itemBuilder: (context, tag) {
          return Obx(() {
            final state = manager.state(tag);

            final ideal = manager.ideal(tag);

            return TagTile(
              tag: tag,
              ideal: ideal,
              background: state.background,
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
        },
      ),
    );
  }
}
