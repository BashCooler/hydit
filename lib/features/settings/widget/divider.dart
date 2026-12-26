import 'package:flutter/material.dart';
import 'package:niku/namespace.dart' as n;


class const SettingsDivider({
  super.key,
  required final String text,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const .symmetric(horizontal: 24),
      child: Row(
        spacing: 10,
        children: [
          text.n
            ..titleSmall
            ..color = Theme.of(context).dividerColor,
          const Expanded(
            child: Divider(),
          ),
        ],
      ),
    );
  }
}

