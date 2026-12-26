import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:signals/signals_flutter.dart';

import 'package:hydit/utils/url.dart';
import 'package:hydit/services/services.dart';


class SettingsController() extends GetxController {
  //
  final urlController = TextEditingController();
  late final keyController = TextEditingController(text: key.value);

  final enabled = signal(true);

  final https = signal(false);
  final host  = signal('');
  final key   = signal('');

  this {
    load();
  }

  Api get api => Get.find();

  Storage get box => Get.find<Storage>();

  @override
  void onClose() {
    urlController.dispose();
    keyController.dispose();
    for (final signal in [enabled, https, host, key]) {
      signal.dispose();
    }
    super.onClose();
  }

  String get url => '${https.value ? 'https' : 'http'}://$host';

  set url(String url) {
    //
    host.value = url
        .replaceFirst(RegExp(r'^https?:/?/?'), '');

    final uri = Uri.tryParse(url);

    switch (uri?.scheme) {
      case 'http':
        https.value = false;
        urlController.text = host.value;
      case 'https':
        https.value = true;
        urlController.text = host.value;
    }
  }

  void load() {
    url = box.get('url') ?? '';
    key.value = box.get('key') ?? '';
  }

  Future<Result<String>> save() async {
    return runCatching(
      () {
        enabled.value = false;
        return validateUrl(url);
      },
    ).mapCatching(
      (url) async {
        final access = await Api(url: url, key: key.value)
            .getVerifyAccessKey();

        box.put<String>('url', url);
        box.put<String>('key', key.value);

        await Native.savePreferences(url, key.value);

        api.update(url, key.value);

        return access;
      },
    ).map(
      (r) => switch (r) {
        {'human_description': final String msg} => msg,
        _ => 'Successfully saved key and url',
      },
    ).tap(
      (r) => enabled.value = true,
    );
  }
}
