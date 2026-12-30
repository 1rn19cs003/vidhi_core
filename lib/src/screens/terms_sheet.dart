import 'package:flutter/material.dart';

import '../i18n/vidhi_strings.dart';
import '../i18n/vidhi_text.dart';
import '../theme/vidhi_theme.dart';
import '../widgets/atoms.dart';

/// One heading and its points in the terms.
typedef VidhiTermsPart = (String title, List<String> points);

/// Vidhi's terms, in the chosen language. Keep in step with `/legal/terms` on the server.
List<VidhiTermsPart> vidhiTerms({required bool pandit}) {
  final lang = vidhiLanguage.value;
  return [
    if (pandit)
      (
        tr('My promises as a Vidhi Pandit'),
        [
          tr('I will arrive on time.'),
          tr('I will charge only the price shown and ask for no extra money.'),
          tr('I will behave respectfully in every home.'),
          tr('I will not take customers outside Vidhi.'),
        ],
      ),
    (
      tr('Bookings and payment'),
      [
        tr(
          'A Pandit must accept a request before the customer pays the advance.',
        ),
        tr('The balance is due before the puja is closed.'),
        tr(
          'Start and completion codes are shared only when the puja really starts and ends.',
        ),
      ],
    ),
    (
      tr('Cancellation and refunds'),
      [
        tr(
          'Full refund if no Pandit has accepted yet, or if we or the Pandit cancel and there is no replacement.',
        ),
        tr(
          'Otherwise: more than 72 hours before the puja 100%, 24 to 72 hours 50%, under 24 hours no refund.',
        ),
      ],
    ),
    (
      tr('Conduct'),
      [
        tr(
          'Be respectful and keep payments inside Vidhi. We may suspend accounts that misuse the service.',
        ),
      ],
    ),
    for (var i = 1; i <= 4; i++)
      (
        VidhiStrings.t(
          lang,
          'term_${i}_title',
        ).replaceFirst(RegExp(r'^\d+\.\s*'), ''),
        [VidhiStrings.t(lang, 'term_${i}_body')],
      ),
  ];
}

/// The user's answer to the terms. The page and the terms window share one, so
/// their two checkboxes always show the same thing.
class VidhiTermsConsent extends ChangeNotifier {
  bool _read = false;
  bool _agreed = false;

  /// The user has scrolled to the end at least once.
  bool get read => _read;
  bool get agreed => _agreed;

  void markRead() {
    if (_read) return;
    _read = true;
    notifyListeners();
  }

  set agreed(bool value) {
    // Nobody can agree to terms they have not read.
    final next = value && _read;
    if (next == _agreed) return;
    _agreed = next;
    notifyListeners();
  }
}

/// Opens the terms in a scrollable window. The box to agree unlocks at the end of the text.
Future<void> showVidhiTermsSheet(
  BuildContext context, {
  required bool pandit,
  required VidhiTermsConsent consent,
}) => showModalBottomSheet<void>(
  context: context,
  isScrollControlled: true,
  useSafeArea: true,
  backgroundColor: VidhiColors.white,
  builder: (_) => FractionallySizedBox(
    heightFactor: 0.92,
    child: ListenableBuilder(
      listenable: consent,
      builder: (_, _) => _TermsSheet(pandit: pandit, consent: consent),
    ),
  ),
);

class _TermsSheet extends StatefulWidget {
  final bool pandit;
  final VidhiTermsConsent consent;

  const _TermsSheet({required this.pandit, required this.consent});

  @override
  State<_TermsSheet> createState() => _TermsSheetState();
}

class _TermsSheetState extends State<_TermsSheet> {
  final _scroll = ScrollController();

  @override
  void initState() {
    super.initState();
    _scroll.addListener(_checkEnd);
    // A tall screen may show everything without scrolling.
    WidgetsBinding.instance.addPostFrameCallback((_) => _checkEnd());
  }

  void _checkEnd() {
    if (mounted && _scroll.hasClients && _scroll.position.extentAfter < 24) {
      widget.consent.markRead();
    }
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final consent = widget.consent;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  tr('Terms and conditions'),
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              IconButton(
                tooltip: tr('Close'),
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.close_rounded),
              ),
            ],
          ),
          Expanded(
            child: Scrollbar(
              controller: _scroll,
              thumbVisibility: true,
              child: SingleChildScrollView(
                controller: _scroll,
                padding: const EdgeInsets.only(right: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (final (i, (title, points)) in vidhiTerms(
                      pandit: widget.pandit,
                    ).indexed) ...[
                      Padding(
                        padding: const EdgeInsets.only(top: 14, bottom: 4),
                        child: Text(
                          '${i + 1}. $title',
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ),
                      for (final point in points)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 4),
                          child: Text(
                            points.length > 1 ? '•  $point' : point,
                            style: const TextStyle(
                              color: VidhiColors.textSecondary,
                              height: 1.4,
                            ),
                          ),
                        ),
                    ],
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),
          ),
          const Divider(height: 1),
          if (!consent.read)
            TextButton.icon(
              icon: const Icon(Icons.arrow_downward_rounded, size: 18),
              label: Text(tr('Scroll to the end to agree')),
              onPressed: () => _scroll.animateTo(
                (_scroll.offset + _scroll.position.viewportDimension * 0.8)
                    .clamp(0, _scroll.position.maxScrollExtent),
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeOut,
              ),
            ),
          CheckboxListTile(
            contentPadding: EdgeInsets.zero,
            controlAffinity: ListTileControlAffinity.leading,
            value: consent.agreed,
            onChanged: consent.read ? (v) => consent.agreed = v ?? false : null,
            title: Text(tr('I have read these terms and I agree')),
          ),
          VidhiButton(
            label: tr('Agree and continue'),
            onPressed: consent.agreed ? () => Navigator.pop(context) : null,
          ),
        ],
      ),
    );
  }
}
