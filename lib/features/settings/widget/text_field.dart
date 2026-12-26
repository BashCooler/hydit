import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';


class const SettingsTextField({
  super.key,
  final bool enabled = true,
  required final TextEditingController controller,
  final Widget? prefixIcon,
  required final String labelText,
  final EdgeInsets padding = const .symmetric(horizontal: 24),
  required final void Function(String) onChanged,
}) extends HookWidget {
  //
  @override
  Widget build(BuildContext context) {
    //
    final focus = useState(false);

    final node = useFocusNode();

    useEffect(
      () {
        void listener() => focus.value = node.hasFocus;

        node.addListener(listener);

        return () => node.removeListener(listener);
      },
      [node],
    );

    final containerDecoration = BoxDecoration(
      color: Theme
          .of(context)
          .colorScheme
          .surfaceContainerHighest,
      borderRadius: .circular(8),
    );

    final inputDecoration = InputDecoration(
      prefixIcon: prefixIcon,
      labelText: labelText,
      border: .none,
      enabledBorder: .none,
      focusedBorder: .none,
      contentPadding: const .symmetric(horizontal: 12, vertical: 8),
      suffixIcon: focus.value
          ? Actions(text: controller, onChanged: onChanged)
          : const SizedBox.shrink(),
    );

    return Padding(
      padding: padding,
      child: Container(
        decoration: containerDecoration,
        child: TextField(
          textAlignVertical: .center,
          enabled: enabled,
          onChanged: onChanged,
          controller: controller,
          focusNode: node,
          onTapOutside: (_) => node.unfocus(),
          decoration: inputDecoration,
        ),
      ),
    );
  }
}


class const Actions({
  super.key,
  required final TextEditingController text,
  required final void Function(String) onChanged,
}) extends StatelessWidget {
  //
  void paste(TextEditingController controller) async {
    //
    final text = await Clipboard
        .getData(Clipboard.kTextPlain)
        .then((data) => data?.text);

    if (text != null) {
      controller.text = text;
      onChanged(text);
    }
  }

  void clear() {
    text.clear();
    onChanged('');
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 5,
      mainAxisSize: .min,
      children: [
        IconButton(
          icon: const Icon(Icons.paste),
          onPressed: () => paste(text),
        ),
        IconButton(
          icon: const Icon(Icons.clear),
          onPressed: clear,
        ),
      ],
    );
  }
}
