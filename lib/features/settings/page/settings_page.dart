import 'package:flutter/material.dart';
import 'package:niku/namespace.dart' as n;
import 'package:signals/signals_flutter.dart';

import 'package:hydit/services/services.dart';
import 'package:hydit/widgets/common/swipeable.dart';

import '../getx/settings.dart';
import '../widget/divider.dart';
import '../widget/text_field.dart';
import '../widget/version_tile.dart';


class const Settings({super.key}) extends SignalStatefulWidget {
  @override
  State<Settings> createState() => _SettingsState();
}

class _SettingsState extends State<Settings> {
  //
  final settings = SettingsController();

  @override
  void dispose() {
    settings.onClose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    //
    return SwipeableScaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        elevation: 2,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const .symmetric(vertical: 15),
          child: Column(
            spacing: 15,
            mainAxisSize: .min,
            children: [
              const SettingsDivider(text: 'Connection'),

              SettingsTextField(
                labelText: 'Url',
                onChanged: (url) => settings.url = url,
                enabled: settings.enabled.value,
                controller: settings.urlController,
              ),

              SettingsTextField(
                labelText: 'API Key',
                onChanged: (key) => settings.key.value = key,
                enabled: settings.enabled.value,
                controller: settings.keyController,
              ),

              SwitchListTile(
                title: 'Use HTTPS'.n..bodyLarge,
                value: settings.https.value,
                contentPadding: const .symmetric(horizontal: 24),
                onChanged: settings.enabled.value
                    ? (value) => settings.https.value = value
                    : null,
              ),

              ListTile(
                title: 'Verify and save'.n,
                leading: const Padding(
                  padding: .all(8),
                  child: Icon(Icons.save, size: 32),
                ),
                enabled: settings.enabled.value,
                onTap: () => settings.save().match(
                  ok: (msg) => Snack.success('Success', msg),
                  err: Snack.error,
                ),
              ),

              const SettingsDivider(text: 'About'),

              const VersionTile(),
            ],
          ),
        ),
      ),
    );
  }
}
