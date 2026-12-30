import 'package:flutter/material.dart';
import '../i18n/vidhi_text.dart';
import 'package:url_launcher/url_launcher.dart';
import '../api/vidhi_api_client.dart';
import '../theme/vidhi_theme.dart';
import 'notice.dart';

/// Opens a public policy page (privacy, terms or account-deletion) in the browser.
Future<void> openVidhiLegalPage(
  BuildContext context,
  VidhiApiClient api,
  String page,
) async {
  final uri = Uri.parse(api.legalUrl(page));
  var opened = false;
  try {
    opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
  } catch (_) {}
  if (!opened && context.mounted) {
    showVidhiMessage(
      context,
      tr('Open {0} in your browser', [uri]),
      kind: VidhiNoticeKind.info,
    );
  }
}

/// Asks for a short text such as a reason. Returns null when dismissed.
Future<String?> askVidhiText(
  BuildContext context, {
  required String title,
  required String message,
  required String label,
  required String confirmLabel,
  int minLength = 3,
  bool Function(String text)? accepts,
}) {
  final controller = TextEditingController();
  return showDialog<String>(
    context: context,
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, setState) => AlertDialog(
        title: Text(title),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(message, style: const TextStyle(fontSize: 13)),
              const SizedBox(height: 12),
              TextField(
                controller: controller,
                maxLines: 3,
                minLines: 1,
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(labelText: label),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(tr('Back')),
          ),
          FilledButton(
            onPressed:
                (accepts?.call(controller.text.trim()) ??
                    controller.text.trim().length >= minLength)
                ? () => Navigator.pop(ctx, controller.text.trim())
                : null,
            child: Text(confirmLabel),
          ),
        ],
      ),
    ),
  );
}

/// Asks before removing something that cannot be brought back.
Future<bool> confirmVidhiDelete(
  BuildContext context, {
  required String title,
  required String detail,
  String? confirmLabel,
}) async =>
    await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(title),
        content: Text(detail),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(tr('Back')),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: VidhiColors.error),
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(confirmLabel ?? tr('Delete')),
          ),
        ],
      ),
    ) ??
    false;

/// Deletes the account once the person has typed DELETE. Returns whether it is gone.
Future<bool> deleteVidhiAccount(
  BuildContext context,
  VidhiApiClient api, {
  required String message,
  required String reason,
}) async {
  final typed = await askVidhiText(
    context,
    title: tr('Delete Account?'),
    message: message,
    label: tr('Type DELETE to confirm'),
    confirmLabel: tr('Delete Account'),
    accepts: (text) => text.toUpperCase() == 'DELETE',
  );
  if (typed == null) return false;
  try {
    await api.post('/auth/me/delete-request', {
      'confirmPhrase': 'DELETE',
      'reason': reason,
    });
    return true;
  } catch (e) {
    if (context.mounted) {
      showVidhiMessage(
        context,
        tr('Could not delete account: {0}', [e]),
        kind: VidhiNoticeKind.error,
      );
    }
    return false;
  }
}

/// Raises a dispute on a booking so the operations team can follow up.
Future<void> reportVidhiProblem(
  BuildContext context,
  VidhiApiClient api,
  String bookingId, {
  bool asPandit = false,
}) async {
  final scenarios = <String, String>{
    if (asPandit) 'CUSTOMER_UNAVAILABLE': tr('Customer not available'),
    if (!asPandit) 'PANDIT_NO_SHOW': tr('Pandit did not arrive'),
    'PARTIAL_PUJA': tr('Puja not completed fully'),
    'PAYMENT_DISPUTE': tr('Payment problem'),
    'MISCONDUCT': tr('Behaviour problem'),
  };
  var scenario = scenarios.keys.first;
  final details = TextEditingController();

  final send = await showDialog<bool>(
    context: context,
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, setState) => AlertDialog(
        title: Text(tr('Report a problem')),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Wrap(
                spacing: 8,
                runSpacing: 4,
                children: [
                  for (final entry in scenarios.entries)
                    ChoiceChip(
                      label: Text(entry.value),
                      selected: scenario == entry.key,
                      onSelected: (_) => setState(() => scenario = entry.key),
                    ),
                ],
              ),
              const SizedBox(height: 12),
              TextField(
                controller: details,
                minLines: 2,
                maxLines: 4,
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(labelText: tr('What happened?')),
              ),
              const SizedBox(height: 8),
              Text(
                tr('Our team will contact you. In an emergency call 112.'),
                style: TextStyle(
                  fontSize: 12,
                  color: VidhiColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(tr('Back')),
          ),
          FilledButton(
            onPressed: details.text.trim().length >= 5
                ? () => Navigator.pop(ctx, true)
                : null,
            child: Text(tr('Send')),
          ),
        ],
      ),
    ),
  );
  if (send != true || !context.mounted) return;
  try {
    await api.post('/disputes', {
      'bookingId': bookingId,
      'scenario': scenario,
      'description': details.text.trim(),
    });
    if (context.mounted) {
      showVidhiMessage(context, tr('Report sent. Our team will follow up.'));
    }
  } catch (e) {
    if (context.mounted) showVidhiMessage(context, e);
  }
}
