import 'package:niku/namespace.dart' as n;
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:url_launcher/url_launcher_string.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'package:hydit/utils/utils.dart';
import 'package:hydit/services/services.dart';


class VersionTile extends HookWidget {
  const VersionTile({super.key});

  static Future<void> checkForUpdates() async {

    final release = await UpdateService.latestRelease()
        .tapFailure(Snack.error)
        .getOrNull();

    if (release == null) return;

    Snack.snackBar(
      release.isUpdate
          ? const Icon(Icons.system_update_alt)
          : const Icon(Icons.check),
      release.isUpdate
          ? 'Update available'
          : 'Up to date',
      release.isUpdate
          ? 'Version ${release.version}'
          : 'You have the latest version',
      TextButton.icon(
        onPressed: () => release.htmlUrl?.let(launchUrlString),
        label: const Text('Release'),
        icon: const FaIcon(FontAwesomeIcons.github),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    final future = useMemoized(UpdateService.current);

    final version = useFuture(future, initialData: 'v0.0.0');

    final checking = useState(false);

    return ListTile(
      enabled: !checking.value,
      leading: const Padding(
        padding: .all(8),
        child: FaIcon(FontAwesomeIcons.github, size: 32),
      ),
      title: 'v${version.data}'.n,
      subtitle: const Text('Check for updates'),
      onTap: () => checkForUpdates().loading(checking),
    );
  }
}
