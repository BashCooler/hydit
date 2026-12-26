import 'package:get/get.dart';
import 'package:flutter/material.dart';

import 'package:hydit/utils/url.dart';
import 'package:hydit/utils/utils.dart';
import 'package:hydit/services/services.dart';
import 'package:signals_flutter/src/core/signal.dart';


class SettingsController() extends GetxController with SignalsLifecycle {
  //
  final urlController = TextEditingController();
  late final keyController = TextEditingController(text: key.value);

  late final enabled = useSignal(true);

  late final https = useSignal(false);
  String _host = '';
  late final FlutterSignal<String> key;

  this {
    url = box.get('url') ?? '';
    key = useSignal(
      box.get('key') ?? '',
    );
  }

  Api get api => Get.find();

  Storage get box => Get.find<Storage>();

  @override
  void onClose() {
    urlController.dispose();
    keyController.dispose();
    super.onClose();
  }

  String get url => '${https.value ? 'https' : 'http'}://$_host';

  set url(String url) {
    //
    _host = url.replaceFirst(RegExp(r'^https?:/?/?'), '');

    final uri = Uri.tryParse(url);

    switch (uri?.scheme) {
      case 'http':
        https.value = false;
        urlController.text = _host;
      case 'https':
        https.value = true;
        urlController.text = _host;
    }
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
