import 'package:flutter/material.dart';
import 'package:niku/namespace.dart' as n;
import 'package:flutter_hooks/flutter_hooks.dart';

import 'package:hydit/utils/utils.dart';
import 'package:hydit/services/services.dart';
import 'package:hydit/widgets/common/swipeable.dart';

import '../getx/settings.dart';
import '../widget/text_field.dart';
import '../widget/version_tile.dart';


class const Settings({super.key}) extends HookWidget {
  @override
  Widget build(BuildContext context) {
    //
    final settings = useGetxController(() => SettingsController());

    final keyController = useTextEditingController(text: settings.key);

    final https = useState(settings.https);

    final saving = useState(false);

    return SwipeableScaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        elevation: 2,
      ),
      body: SingleChildScrollView(
        child: Column(
          spacing: 15,
          mainAxisSize: .min,
          children: [

            const Divider(color: Colors.transparent),

            SettingsTextField(
              labelText: 'Url',
              onChanged: (url) => settings.url = url,
              enabled: !saving.value,
              controller: settings.urlController,
            ),

            SettingsTextField(
              labelText: 'API Key',
              onChanged: (key) => settings.key = key,
              enabled: !saving.value,
              controller: keyController,
            ),

            SwitchListTile(
              title: 'Use HTTPS'.n..bodyLarge,
              value: https.value,
              contentPadding: const .symmetric(horizontal: 24),
              onChanged: saving.value
                  ? null
                  : (value) => settings.https = https.value = value,
            ),

            ListTile(
              title: 'Verify and save'.n,
              leading: const Padding(
                padding: .all(8),
                child: Icon(Icons.save, size: 32),
              ),
              enabled: !saving.value,
              onTap: () => settings.save().loading(saving).match(
                ok: (msg) => Snack.success('Success', msg),
                err: Snack.error,
              ),
            ),

            const VersionTile(),
          ],
        ),
      ),
    );
  }
}
