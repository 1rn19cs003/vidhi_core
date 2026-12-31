import 'dart:async';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../api/vidhi_api_client.dart';
import '../i18n/document_rules.dart';
import '../i18n/vidhi_text.dart';
import '../theme/vidhi_theme.dart';
import '../widgets/atoms.dart';

/// One message of the server's list in the chosen language, or null when this app is too old to know it.
String? vidhiMessageText(Map<String, dynamic> message, {required bool pandit}) {
  final amount = (message['amountInr'] as num?)?.toStringAsFixed(0) ?? '';
  final reason = message['reason'] as String?;
  String withReason(String text) => reason == null || reason.isEmpty
      ? text
      : '$text ${tr('Reason: {0}', [vidhiReviewNote(reason)])}';
  return switch (message['kind']) {
    'NEW_REQUEST' => tr('New puja request. Please answer it soon.'),
    'PAY_ADVANCE' => tr(
      'Your Pandit accepted. Pay the advance to confirm the booking.',
    ),
    'CONFIRMED' =>
      pandit
          ? tr('The customer has paid. This puja is confirmed.')
          : tr('Your booking is confirmed.'),
    'PANDIT_FOUND' => tr('We found a Pandit for your puja.'),
    'GIVEN_BY_STAFF' => tr('Our team gave you this puja.'),
    'GIVEN_TO_OTHER' => tr('This puja was given to another Pandit.'),
    'DATE_CHANGED' => tr(
      'The customer chose a new date. Please accept or decline it.',
    ),
    'PANDIT_CANCELLED' => tr(
      'Your Pandit cannot come. We are asking another one.',
    ),
    'CANCELLED' => tr('The customer cancelled this booking.'),
    'CANCELLED_NO_PANDIT' => tr(
      'No Pandit was available, so this booking is cancelled. Any money you paid comes back.',
    ),
    'CANCELLED_BY_STAFF' => tr('Our team cancelled this booking.'),
    'BEING_CHECKED' => tr(
      'Our team is checking this booking and may call you.',
    ),
    'COMPLETED' => tr('Your puja is complete. You can rate your Pandit.'),
    'REMINDER' => tr('Your puja is coming up.'),
    'REPORT_CLOSED' => tr(
      'We decided on the reported problem. Open the booking to read it.',
    ),
    'REFUND_SENT' => tr('₹{0} was sent back to you.', [amount]),
    'PAYOUT_SENT' => tr('₹{0} was sent to your bank or UPI.', [amount]),
    'APPROVED' => tr('You are approved. Puja requests can reach you now.'),
    'SENT_BACK' => withReason(tr('Your registration needs a correction.')),
    'SUSPENDED' => withReason(
      tr('Your account is suspended. You get no new requests.'),
    ),
    _ => null,
  };
}

Future<List<Map<String, dynamic>>> _loadMessages(
  VidhiApiClient api,
  bool pandit,
) async {
  final list =
      await api.get(
            '/notifications/mine?persona=${pandit ? 'PANDIT' : 'CUSTOMER'}',
          )
          as List<dynamic>;
  return [
    for (final item in list.whereType<Map<String, dynamic>>())
      if (vidhiMessageText(item, pandit: pandit) != null) item,
  ];
}

/// A bell that opens the messages, with a dot while there is one the person has not seen.
class VidhiMessagesButton extends StatefulWidget {
  final VidhiApiClient api;
  final bool pandit;

  /// Opens the booking a message is about.
  final Future<void> Function(String bookingId) onOpenBooking;

  const VidhiMessagesButton({
    super.key,
    required this.api,
    this.pandit = false,
    required this.onOpenBooking,
  });

  @override
  State<VidhiMessagesButton> createState() => _VidhiMessagesButtonState();
}

class _VidhiMessagesButtonState extends State<VidhiMessagesButton> {
  bool _unseen = false;
  late final Timer _timer;
  late final AppLifecycleListener _lifecycle;

  String get _seenKey => 'vidhi_messages_seen_${widget.pandit ? 'p' : 'c'}';

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(minutes: 1), (_) => _check());
    _lifecycle = AppLifecycleListener(onResume: _check);
    _check();
  }

  @override
  void dispose() {
    _timer.cancel();
    _lifecycle.dispose();
    super.dispose();
  }

  Future<void> _check() async {
    try {
      final messages = await _loadMessages(widget.api, widget.pandit);
      final prefs = await SharedPreferences.getInstance();
      final newest = messages.firstOrNull?['id'];
      if (!mounted) return;
      setState(
        () => _unseen = newest != null && newest != prefs.getString(_seenKey),
      );
    } catch (_) {
      // The dot is only a hint; the page itself says when messages cannot be loaded.
    }
  }

  Future<void> _open() async {
    setState(() => _unseen = false);
    await Navigator.push<void>(
      context,
      MaterialPageRoute(
        builder: (_) => VidhiMessagesScreen(
          api: widget.api,
          pandit: widget.pandit,
          onOpenBooking: widget.onOpenBooking,
          onSeen: (newest) async {
            final prefs = await SharedPreferences.getInstance();
            await prefs.setString(_seenKey, newest);
          },
        ),
      ),
    );
    await _check();
  }

  @override
  Widget build(BuildContext context) => IconButton(
    tooltip: tr('Messages'),
    onPressed: _open,
    icon: Badge(
      isLabelVisible: _unseen,
      smallSize: 10,
      backgroundColor: VidhiColors.error,
      child: const Icon(
        Icons.notifications_outlined,
        color: VidhiColors.backgroundDark,
      ),
    ),
  );
}

/// Everything Vidhi told this person, newest first.
class VidhiMessagesScreen extends StatefulWidget {
  final VidhiApiClient api;
  final bool pandit;
  final Future<void> Function(String bookingId) onOpenBooking;

  /// Told the id of the newest message once it is on screen.
  final ValueChanged<String>? onSeen;

  const VidhiMessagesScreen({
    super.key,
    required this.api,
    this.pandit = false,
    required this.onOpenBooking,
    this.onSeen,
  });

  @override
  State<VidhiMessagesScreen> createState() => _VidhiMessagesScreenState();
}

class _VidhiMessagesScreenState extends State<VidhiMessagesScreen> {
  List<Map<String, dynamic>>? _messages;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final messages = await _loadMessages(widget.api, widget.pandit);
      if (!mounted) return;
      setState(() {
        _messages = messages;
        _error = null;
      });
      if (messages.isNotEmpty) {
        widget.onSeen?.call(messages.first['id'] as String);
      }
    } catch (e) {
      if (mounted) setState(() => _error = e.toString());
    }
  }

  void _retry() {
    setState(() => _error = null);
    _load();
  }

  @override
  Widget build(BuildContext context) {
    final messages = _messages;
    return Scaffold(
      appBar: AppBar(title: Text(tr('Messages'))),
      body: messages == null
          ? _error == null
                ? const Padding(
                    padding: EdgeInsets.all(16),
                    child: VidhiSkeletonList(count: 4),
                  )
                : VidhiStateView(
                    icon: Icons.wifi_off_rounded,
                    title: tr('Could not load your messages'),
                    subtitle: _error,
                    actionLabel: tr('Retry'),
                    onAction: _retry,
                  )
          : messages.isEmpty
          ? VidhiStateView(
              icon: Icons.notifications_none_rounded,
              title: tr('No messages yet'),
              subtitle: tr('News about your bookings appears here.'),
            )
          : RefreshIndicator(
              onRefresh: _load,
              child: ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: messages.length,
                separatorBuilder: (_, _) => const SizedBox(height: 10),
                itemBuilder: (_, i) => _card(messages[i]),
              ),
            ),
    );
  }

  Widget _card(Map<String, dynamic> message) {
    final booking = message['booking'] as Map<String, dynamic>?;
    final names = booking?['pujaName'] as Map<String, dynamic>?;
    final puja = names?[vidhiLanguage.value] ?? names?['en'];
    final id = booking?['id'] as String?;
    const small = TextStyle(fontSize: 12, color: VidhiColors.textSecondary);
    return VidhiCard(
      padding: const EdgeInsets.all(14),
      onTap: id == null ? null : () => widget.onOpenBooking(id),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  vidhiMessageText(message, pandit: widget.pandit)!,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                if (booking != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      [
                        ?puja,
                        vidhiDateTime(booking['pujaStartTime'] as String),
                      ].join(' · '),
                      style: const TextStyle(fontSize: 13),
                    ),
                  ),
                const SizedBox(height: 4),
                Text(
                  tr('Sent on {0}', [vidhiDateTime(message['at'] as String)]),
                  style: small,
                ),
              ],
            ),
          ),
          if (id != null)
            const Icon(
              Icons.chevron_right_rounded,
              color: VidhiColors.textSecondary,
            ),
        ],
      ),
    );
  }
}
