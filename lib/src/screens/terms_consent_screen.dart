import 'package:flutter/material.dart';
import '../api/vidhi_api_client.dart';
import '../i18n/vidhi_strings.dart';
import '../theme/vidhi_theme.dart';
import '../widgets/atoms.dart';

class TermsConsentScreen extends StatefulWidget {
  final VidhiApiClient api;
  final VoidCallback onAccepted;
  final VoidCallback? onDeclined;

  const TermsConsentScreen({
    super.key,
    required this.api,
    required this.onAccepted,
    this.onDeclined,
  });

  @override
  State<TermsConsentScreen> createState() => _TermsConsentScreenState();
}

class _TermsConsentScreenState extends State<TermsConsentScreen> {
  bool _agreed = false;
  bool _saving = false;
  String _lang = 'hi';

  @override
  void initState() {
    super.initState();
    widget.api.getLanguage().then((lang) {
      if (mounted) setState(() => _lang = lang);
    });
  }

  Future<void> _accept() async {
    if (!_agreed) return;
    setState(() => _saving = true);
    try {
      await widget.api.post('/auth/me/consent', {
        'accepted': true,
        'languageCode': _lang,
        'policyVersion': 'v1.0',
      });
    } catch (_) {
      // Allow local progress if offline; backend sync will happen on next consent/auth call.
    }
    await widget.api.setAcceptedTerms(true);
    if (mounted) {
      setState(() => _saving = false);
      widget.onAccepted();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: VidhiColors.whiteOff,
      appBar: AppBar(
        title: Text(VidhiStrings.t(_lang, 'terms_title')),
        automaticallyImplyLeading: false,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: VidhiCard(
                  padding: const EdgeInsets.all(20),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: VidhiColors.primaryBg,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Icon(
                                Icons.verified_user_rounded,
                                color: VidhiColors.primary,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                VidhiStrings.t(_lang, 'terms_heading'),
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          VidhiStrings.t(_lang, 'terms_intro'),
                          style: const TextStyle(
                            fontSize: 14,
                            color: VidhiColors.textSecondary,
                          ),
                        ),
                        const SizedBox(height: 14),
                        _TermItem(
                          title: VidhiStrings.t(_lang, 'term_1_title'),
                          body: VidhiStrings.t(_lang, 'term_1_body'),
                        ),
                        _TermItem(
                          title: VidhiStrings.t(_lang, 'term_2_title'),
                          body: VidhiStrings.t(_lang, 'term_2_body'),
                        ),
                        _TermItem(
                          title: VidhiStrings.t(_lang, 'term_3_title'),
                          body: VidhiStrings.t(_lang, 'term_3_body'),
                        ),
                        _TermItem(
                          title: VidhiStrings.t(_lang, 'term_4_title'),
                          body: VidhiStrings.t(_lang, 'term_4_body'),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              CheckboxListTile(
                value: _agreed,
                activeColor: VidhiColors.primary,
                contentPadding: const EdgeInsets.symmetric(horizontal: 4),
                onChanged: (v) => setState(() => _agreed = v ?? false),
                title: Text(
                  VidhiStrings.t(_lang, 'terms_agree'),
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              VidhiButton(
                label: VidhiStrings.t(_lang, 'terms_cta'),
                loading: _saving,
                onPressed: _agreed ? _accept : null,
              ),
              if (widget.onDeclined != null) ...[
                const SizedBox(height: 6),
                TextButton(
                  onPressed: widget.onDeclined,
                  child: Text(
                    VidhiStrings.t(_lang, 'terms_decline'),
                    style: const TextStyle(color: VidhiColors.textSecondary),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _TermItem extends StatelessWidget {
  final String title;
  final String body;

  const _TermItem({required this.title, required this.body});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
          ),
          const SizedBox(height: 4),
          Text(
            body,
            style: const TextStyle(
              fontSize: 13,
              color: VidhiColors.textSecondary,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}
