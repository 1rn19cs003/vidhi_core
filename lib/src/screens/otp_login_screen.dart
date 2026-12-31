import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../api/phone_verifier.dart';
import '../api/vidhi_api_client.dart';
import '../i18n/vidhi_text.dart';
import '../i18n/vidhi_strings.dart';
import '../theme/vidhi_theme.dart';
import '../widgets/atoms.dart';
import '../widgets/booking_dialogs.dart';
import '../widgets/support_contact.dart';

/// Phone OTP authentication screen with optional language selector and consent checkbox.
class OtpLoginScreen extends StatefulWidget {
  /// API client used for OTP request and verification.
  final VidhiApiClient api;

  /// Localization key for the header title.
  final String appTitleKey;

  /// Whether to render larger touch targets.
  final bool largeTargets;

  /// Optional header image asset path.
  final String? headerImageAsset;

  /// Whether to display the top-right language dropdown.
  final bool showLanguageSelector;

  /// Whether to display the inline privacy/terms consent checkbox.
  final bool showConsentCheckbox;

  /// Default country dial code automatically applied when users omit it.
  final String defaultCountryCode;

  /// Optional custom language options; defaults to English, Hindi, and Kannada.
  final List<VidhiDropdownOption<String>>? languageOptions;

  /// This app's name in the server's Firebase settings: `customer` or `pandit`.
  /// Without it only codes sent by our own server work.
  final String? firebaseApp;

  /// Sends and checks the codes that our server leaves to Firebase.
  final VidhiPhoneVerifier? phoneVerifier;

  /// Callback invoked after OTP verification succeeds.
  final VoidCallback onAuthenticated;

  /// Normalizes user phone input by applying [countryCode] when omitted.
  static String normalizePhone(String raw, {String countryCode = '+91'}) {
    final cleaned = raw.trim().replaceAll(RegExp(r'[\s\-()]'), '');
    if (cleaned.isEmpty) return '';
    if (cleaned.startsWith('+')) {
      return '+${cleaned.substring(1).replaceAll(RegExp(r'\D'), '')}';
    }
    final digits = cleaned.replaceAll(RegExp(r'\D'), '');
    final ccDigits = countryCode.replaceAll(RegExp(r'\D'), '');
    if (digits.length == ccDigits.length + 10 && digits.startsWith(ccDigits)) {
      return '+$digits';
    }
    if (digits.length == 11 && digits.startsWith('0')) {
      return '+$ccDigits${digits.substring(1)}';
    }
    return '+$ccDigits$digits';
  }

  /// Creates an [OtpLoginScreen].
  const OtpLoginScreen({
    super.key,
    required this.api,
    required this.appTitleKey,
    this.largeTargets = false,
    this.headerImageAsset,
    this.showLanguageSelector = true,
    this.showConsentCheckbox = true,
    this.defaultCountryCode = '+91',
    this.languageOptions,
    this.firebaseApp,
    this.phoneVerifier,
    required this.onAuthenticated,
  });

  @override
  State<OtpLoginScreen> createState() => _OtpLoginScreenState();
}

class _OtpLoginScreenState extends State<OtpLoginScreen> {
  final _phoneCtrl = TextEditingController();
  final _otpCtrl = TextEditingController();
  String _lang = 'hi';
  bool _otpSent = false;
  bool _consent = false;
  bool _busy = false;
  String? _devOtp;
  String? _error;
  late final VidhiPhoneVerifier _verifier =
      widget.phoneVerifier ?? FirebasePhoneVerifier();

  /// Whether Firebase sent the code that is being typed.
  bool _byFirebase = false;
  bool _signingIn = false;

  @override
  void initState() {
    super.initState();
    widget.api.getLanguage().then((l) {
      if (mounted) setState(() => _lang = l);
    });
  }

  String get _normalizedPhone => OtpLoginScreen.normalizePhone(
    _phoneCtrl.text,
    countryCode: widget.defaultCountryCode,
  );

  bool get _canProceed => !widget.showConsentCheckbox || _consent;

  Future<void> _sendOtp() async {
    if (!_canProceed) {
      setState(() => _error = VidhiStrings.t(_lang, 'consent_required'));
      return;
    }
    final phone = _normalizedPhone;
    if (phone.replaceAll(RegExp(r'\D'), '').length < 11) {
      setState(() => _error = tr('Please enter a valid mobile number.'));
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await widget.api.setLanguage(_lang);
      final res =
          await widget.api.post('/auth/otp/request', {
                'phone': phone,
                if (widget.firebaseApp != null)
                  'firebaseApp': kIsWeb ? 'web' : widget.firebaseApp,
              })
              as Map<String, dynamic>;
      _byFirebase = res['method'] == 'firebase';
      if (_byFirebase) {
        await _verifier.sendCode(
          phone,
          settings: res['firebase'] as Map<String, dynamic>,
          language: _lang,
          onVerified: (proof) {
            if (mounted && phone == _normalizedPhone) _signInWithProof(proof);
          },
        );
        if (!mounted) return;
      }
      final devOtp = res['devOtp'] as String?;
      setState(() {
        _otpSent = true;
        _devOtp = devOtp;
        if (devOtp != null) _otpCtrl.text = devOtp;
      });
    } catch (e) {
      _showProblem(e);
    } finally {
      if (mounted && !_signingIn) setState(() => _busy = false);
    }
  }

  /// A suspended account has its own notice, with the reason and our contact.
  void _showProblem(Object e) {
    if (!mounted || (e is ApiException && e.code == 'ACCOUNT_SUSPENDED')) {
      return;
    }
    setState(() => _error = e.toString());
  }

  Future<void> _verifyOtp() async {
    if (!_canProceed) {
      setState(() => _error = VidhiStrings.t(_lang, 'consent_required'));
      return;
    }
    if (_otpCtrl.text.trim().length != 6) {
      setState(() => _error = tr('Enter the 6-digit OTP.'));
      return;
    }
    await _signIn(() async {
      final code = _otpCtrl.text.trim();
      return _byFirebase
          ? (
              '/auth/firebase/verify',
              {'idToken': await _verifier.confirm(code)},
            )
          : ('/auth/otp/verify', {'phone': _normalizedPhone, 'otp': code});
    });
  }

  Future<void> _signInWithProof(String proof) =>
      _signIn(() async => ('/auth/firebase/verify', {'idToken': proof}));

  /// [request] gives the address on our server and what proves the number.
  Future<void> _signIn(
    Future<(String, Map<String, dynamic>)> Function() request,
  ) async {
    if (_signingIn) return;
    _signingIn = true;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final (path, proof) = await request();
      final res =
          await widget.api.post(path, {
                ...proof,
                'preferredLanguage': _lang,
                'consentAccepted': _consent,
              })
              as Map<String, dynamic>;
      await widget.api.setToken(
        res['accessToken'] as String,
        refreshToken: res['refreshToken'] as String?,
      );
      widget.api.suspension.value = null;
      // Ticked on this page, so the terms page does not ask again
      if (_consent) await widget.api.setAcceptedTerms(true);
      widget.onAuthenticated();
    } catch (e) {
      _showProblem(e);
    } finally {
      _signingIn = false;
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: VidhiColors.whiteOff,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(24, 16, 20, 32),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [VidhiColors.primary, VidhiColors.primaryDark],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(32),
                ),
              ),
              child: SafeArea(
                bottom: false,
                child: Column(
                  children: [
                    if (widget.showLanguageSelector)
                      Align(
                        alignment: Alignment.topRight,
                        child: VidhiDropdown<String>(
                          value: _lang,
                          onDark: true,
                          compact: true,
                          leadingIcon: Icons.translate_rounded,
                          options:
                              widget.languageOptions ??
                              const [
                                VidhiDropdownOption(
                                  value: 'en',
                                  label: 'English',
                                ),
                                VidhiDropdownOption(
                                  value: 'hi',
                                  label: 'हिन्दी',
                                ),
                                VidhiDropdownOption(
                                  value: 'kn',
                                  label: 'ಕನ್ನಡ',
                                ),
                              ],
                          onChanged: (val) async {
                            // An old message would stay in the previous language
                            setState(() {
                              _lang = val;
                              _error = null;
                            });
                            await widget.api.setLanguage(val);
                          },
                        ),
                      ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.18),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.person_rounded,
                        size: 42,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      VidhiStrings.t(_lang, widget.appTitleKey),
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w900,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      tr('ID-checked Panditjis · Transparent Pricing'),
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.white.withValues(alpha: 0.9),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 420),
                child: VidhiCard(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      ValueListenableBuilder(
                        valueListenable: widget.api.suspension,
                        builder: (_, suspended, _) => suspended == null
                            ? const SizedBox.shrink()
                            : VidhiSuspendedNotice(reason: suspended.reason),
                      ),
                      if (_error != null) ...[
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: VidhiColors.errorBg,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            _error!,
                            style: const TextStyle(
                              color: VidhiColors.error,
                              fontSize: 13,
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                      ],
                      TextField(
                        controller: _phoneCtrl,
                        keyboardType: TextInputType.phone,
                        // A code only works for the number it was sent to
                        onChanged: (_) {
                          widget.api.suspension.value = null;
                          if (!_otpSent && _error == null) return;
                          setState(() {
                            _otpSent = false;
                            _devOtp = null;
                            _error = null;
                            _otpCtrl.clear();
                          });
                        },
                        decoration: InputDecoration(
                          labelText: VidhiStrings.t(_lang, 'phone_label'),
                          hintText: '9876543210',
                          prefixText: '${widget.defaultCountryCode}  ',
                          prefixStyle: const TextStyle(
                            fontWeight: FontWeight.w700,
                            color: VidhiColors.textPrimary,
                          ),
                          prefixIcon: const Icon(Icons.phone_android_rounded),
                        ),
                      ),
                      if (_otpSent) ...[
                        const SizedBox(height: 12),
                        if (_devOtp != null)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: VidhiBadge(
                              label: tr('Dev OTP: {0}', [_devOtp]),
                            ),
                          ),
                        TextField(
                          controller: _otpCtrl,
                          keyboardType: TextInputType.number,
                          maxLength: 6,
                          autofillHints: const [AutofillHints.oneTimeCode],
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                          decoration: InputDecoration(
                            labelText: VidhiStrings.t(_lang, 'otp_label'),
                            prefixIcon: const Icon(Icons.lock_outline_rounded),
                            counterText: '',
                          ),
                        ),
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: _busy ? null : _sendOtp,
                            child: Text(tr('Send a new OTP')),
                          ),
                        ),
                      ],
                      if (widget.showConsentCheckbox) ...[
                        const SizedBox(height: 10),
                        CheckboxListTile(
                          value: _consent,
                          contentPadding: EdgeInsets.zero,
                          controlAffinity: ListTileControlAffinity.leading,
                          onChanged: (v) => setState(() {
                            _consent = v ?? false;
                            if (_consent &&
                                _error ==
                                    VidhiStrings.t(_lang, 'consent_required')) {
                              _error = null;
                            }
                          }),
                          title: Text(
                            VidhiStrings.t(_lang, 'consent'),
                            style: const TextStyle(
                              fontSize: 12,
                              color: VidhiColors.textPrimary,
                            ),
                          ),
                        ),
                      ],
                      if (widget.showConsentCheckbox)
                        Wrap(
                          alignment: WrapAlignment.center,
                          children: [
                            for (final (label, page) in [
                              (tr('Privacy Policy'), 'privacy'),
                              (tr('Terms and conditions'), 'terms'),
                            ])
                              TextButton(
                                onPressed: () => openVidhiLegalPage(
                                  context,
                                  widget.api,
                                  page,
                                ),
                                child: Text(
                                  label,
                                  style: const TextStyle(fontSize: 12),
                                ),
                              ),
                          ],
                        ),
                      const SizedBox(height: 14),
                      VidhiButton(
                        label: VidhiStrings.t(
                          _lang,
                          _otpSent ? 'verify_otp' : 'send_otp',
                        ),
                        large: widget.largeTargets,
                        loading: _busy,
                        onPressed: _canProceed
                            ? (_otpSent ? _verifyOtp : _sendOtp)
                            : null,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
