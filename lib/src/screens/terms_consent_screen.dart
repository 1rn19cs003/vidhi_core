import 'package:flutter/material.dart';
import '../api/vidhi_api_client.dart';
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

  Future<void> _accept() async {
    if (!_agreed) return;
    setState(() => _saving = true);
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
        title: const Text('Terms & Privacy'),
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
                            const Expanded(
                              child: Text(
                                'Vidhi Terms & Conditions',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'Before you book or perform pujas on Vidhi, please review and agree to our platform terms:',
                          style: TextStyle(
                            fontSize: 14,
                            color: VidhiColors.textSecondary,
                          ),
                        ),
                        const SizedBox(height: 14),
                        const _TermItem(
                          title: '1. Transparent Puja Pricing & Bookings',
                          body:
                              'All puja dakshina and samagri charges are displayed upfront before booking. Cancellations and reschedules follow the active city policy.',
                        ),
                        const _TermItem(
                          title: '2. Verified Panditjis & Safety',
                          body:
                              'Vidhi verifies Panditji credentials and uses OTP start/completion verification for every scheduled ritual.',
                        ),
                        const _TermItem(
                          title: '3. Location & Contact Privacy',
                          body:
                              'Your saved addresses, phone number, and location coordinates are used solely for pandit assignment, arrival navigation, and booking updates.',
                        ),
                        const _TermItem(
                          title: '4. Respectful Conduct',
                          body:
                              'Both customers and Panditjis agree to maintain respectful, safe, and punctual conduct during all scheduled rituals.',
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
                title: const Text(
                  'I have read and agree to the Vidhi Terms & Conditions and Privacy Policy.',
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                ),
              ),
              const SizedBox(height: 8),
              VidhiButton(
                label: 'Agree & Continue',
                loading: _saving,
                onPressed: _agreed ? _accept : null,
              ),
              if (widget.onDeclined != null) ...[
                const SizedBox(height: 6),
                TextButton(
                  onPressed: widget.onDeclined,
                  child: const Text(
                    'Decline & Sign Out',
                    style: TextStyle(color: VidhiColors.textSecondary),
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
          Text(title, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
          const SizedBox(height: 4),
          Text(
            body,
            style: const TextStyle(fontSize: 13, color: VidhiColors.textSecondary, height: 1.4),
          ),
        ],
      ),
    );
  }
}
