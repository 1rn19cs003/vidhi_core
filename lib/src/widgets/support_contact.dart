import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../api/app_policy.dart';
import '../i18n/vidhi_text.dart';
import '../theme/vidhi_theme.dart';
import 'atoms.dart';
import 'notice.dart';

/// Buttons to call, message or write to Vidhi. Shows nothing until a contact is set on the server.
class VidhiSupportButtons extends StatelessWidget {
  const VidhiSupportButtons({super.key});

  @override
  Widget build(BuildContext context) => ValueListenableBuilder(
    valueListenable: vidhiSupport,
    builder: (context, support, _) {
      if (support.isEmpty) return const SizedBox.shrink();
      final digits = support.whatsapp?.replaceAll(RegExp(r'\D'), '');
      return Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          for (final (value, icon, label, uri) in [
            (
              support.phone,
              Icons.call_outlined,
              tr('Call us'),
              Uri(scheme: 'tel', path: support.phone),
            ),
            (
              support.whatsapp,
              Icons.chat_outlined,
              tr('WhatsApp us'),
              Uri.https('wa.me', '/$digits'),
            ),
            (
              support.email,
              Icons.mail_outline,
              tr('Email us'),
              Uri(scheme: 'mailto', path: support.email),
            ),
          ])
            if (value != null)
              OutlinedButton.icon(
                icon: Icon(icon, size: 18),
                label: Text(label),
                onPressed: () => _open(context, uri, value),
              ),
        ],
      );
    },
  );

  /// Without an app for it, the number or address is shown so it can be typed elsewhere.
  Future<void> _open(BuildContext context, Uri uri, String value) async {
    var opened = false;
    try {
      opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (_) {}
    if (!opened && context.mounted) {
      showVidhiMessage(context, value, kind: VidhiNoticeKind.info);
    }
  }
}

/// "Need help?" with the ways to reach Vidhi. Takes no space until a contact is set on the server.
class VidhiSupportCard extends StatelessWidget {
  const VidhiSupportCard({super.key});

  @override
  Widget build(BuildContext context) => ValueListenableBuilder(
    valueListenable: vidhiSupport,
    builder: (context, support, _) => support.isEmpty
        ? const SizedBox.shrink()
        : Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: VidhiCard(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    tr('Need help?'),
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    tr(
                      'Talk to our team about a booking, money or your account.',
                    ),
                    style: const TextStyle(
                      fontSize: 12,
                      color: VidhiColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const VidhiSupportButtons(),
                ],
              ),
            ),
          ),
  );
}

/// Tells a suspended person why, and how to reach us.
class VidhiSuspendedNotice extends StatelessWidget {
  final String? reason;

  const VidhiSuspendedNotice({super.key, this.reason});

  @override
  Widget build(BuildContext context) => VidhiNotice(
    kind: VidhiNoticeKind.error,
    text: tr('Your account is suspended. Please contact our support team.'),
    detail: reason == null || reason!.isEmpty
        ? null
        : tr('Reason: {0}', [reason]),
    child: const VidhiSupportButtons(),
  );
}
