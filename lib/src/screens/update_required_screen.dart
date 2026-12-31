import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../i18n/vidhi_text.dart';
import '../widgets/atoms.dart';
import '../widgets/notice.dart';

/// Shown when the installed app is too old, with a button that opens it in the Play Store.
class VidhiUpdateScreen extends StatelessWidget {
  final String subtitle;

  /// The app's id in the Play Store, such as `com.example.app`.
  final String packageId;

  const VidhiUpdateScreen({
    super.key,
    required this.subtitle,
    required this.packageId,
  });

  Future<void> _openStore(BuildContext context) async {
    final page = Uri.https('play.google.com', '/store/apps/details', {
      'id': packageId,
    });
    var opened = false;
    try {
      opened = await launchUrl(page, mode: LaunchMode.externalApplication);
    } catch (_) {}
    if (!opened && context.mounted) {
      showVidhiMessage(
        context,
        tr('Open {0} in your browser', [page]),
        kind: VidhiNoticeKind.info,
      );
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: Builder(
      builder: (context) => VidhiStateView(
        icon: Icons.system_update_rounded,
        title: tr('Update Required'),
        subtitle: subtitle,
        actionLabel: tr('Update now'),
        onAction: () => _openStore(context),
      ),
    ),
  );
}
