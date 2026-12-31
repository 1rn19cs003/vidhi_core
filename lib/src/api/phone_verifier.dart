import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../i18n/vidhi_text.dart';

/// Checks a phone number with a code that somebody else than our server sends.
abstract interface class VidhiPhoneVerifier {
  /// Asks for an SMS with a code. [settings] are the ones our server gave for this.
  ///
  /// Some Android phones read the SMS themselves; then [onVerified] gets the proof
  /// and nobody has to type anything.
  Future<void> sendCode(
    String phone, {
    required Map<String, dynamic> settings,
    required String language,
    required void Function(String proof) onVerified,
  });

  /// The proof for our server that [code] was right.
  Future<String> confirm(String code);
}

/// Why a number could not be checked, in the person's language.
class VidhiPhoneProblem implements Exception {
  /// The words to show.
  final String message;

  /// Creates a [VidhiPhoneProblem].
  const VidhiPhoneProblem(this.message);

  @override
  String toString() => message;
}

/// Lets Google Firebase send the SMS and check the code.
class FirebasePhoneVerifier implements VidhiPhoneVerifier {
  String? _verificationId;
  ({String phone, int token})? _resend;
  ConfirmationResult? _webResult;
  int _request = 0;

  /// A code works once at Firebase. If our server could not be reached after that,
  /// the same code must still work on the next try.
  ({String code, String proof})? _confirmed;

  @override
  Future<void> sendCode(
    String phone, {
    required Map<String, dynamic> settings,
    required String language,
    required void Function(String proof) onVerified,
  }) => _inPlainWords(() async {
    final request = ++_request;
    _verificationId = null;
    _webResult = null;
    _confirmed = null;
    if (Firebase.apps.isEmpty) {
      await Firebase.initializeApp(
        options: FirebaseOptions(
          apiKey: settings['apiKey'] as String,
          appId: settings['appId'] as String,
          messagingSenderId: settings['messagingSenderId'] as String,
          projectId: settings['projectId'] as String,
          authDomain: settings['authDomain'] as String?,
        ),
      );
    }
    final auth = FirebaseAuth.instance;
    await auth.setLanguageCode(language);
    if (kIsWeb) {
      _webResult = await auth.signInWithPhoneNumber(phone);
      return;
    }

    final sent = Completer<void>();
    await auth.verifyPhoneNumber(
      phoneNumber: phone,
      timeout: const Duration(seconds: 60),
      forceResendingToken: _resend?.phone == phone ? _resend?.token : null,
      codeSent: (id, resendToken) {
        if (request == _request) {
          _verificationId = id;
          _resend = resendToken == null
              ? null
              : (phone: phone, token: resendToken);
        }
        if (!sent.isCompleted) sent.complete();
      },
      verificationFailed: (e) {
        if (!sent.isCompleted) sent.completeError(e);
      },
      verificationCompleted: (credential) async {
        try {
          final proof = await _proof(
            await auth.signInWithCredential(credential),
          );
          // The person may have typed another number in the meantime
          if (request == _request) onVerified(proof);
        } on Exception {
          // The code can still be typed
        } finally {
          if (!sent.isCompleted) sent.complete();
        }
      },
      codeAutoRetrievalTimeout: (_) {},
    );
    await sent.future;
  });

  @override
  Future<String> confirm(String code) => _inPlainWords(() async {
    if (_confirmed case final done? when done.code == code) return done.proof;
    final UserCredential signedIn;
    if (_webResult case final result?) {
      signedIn = await result.confirm(code);
    } else if (_verificationId case final id?) {
      signedIn = await FirebaseAuth.instance.signInWithCredential(
        PhoneAuthProvider.credential(verificationId: id, smsCode: code),
      );
    } else {
      throw FirebaseAuthException(code: 'session-expired');
    }
    final proof = await _proof(signedIn);
    _confirmed = (code: code, proof: proof);
    return proof;
  });

  /// Our own server keeps people signed in, so Firebase is left right away.
  Future<String> _proof(UserCredential signedIn) async {
    final token = await signedIn.user?.getIdToken();
    await FirebaseAuth.instance.signOut();
    if (token == null) throw FirebaseAuthException(code: 'no-token');
    return token;
  }

  Future<T> _inPlainWords<T>(Future<T> Function() action) async {
    try {
      return await action();
    } on FirebaseException catch (e) {
      debugPrint('Phone check failed: ${e.code} ${e.message}');
      throw VidhiPhoneProblem(phoneProblemText(e.code));
    } on PlatformException catch (e) {
      debugPrint('Phone check failed: ${e.code} ${e.message}');
      throw VidhiPhoneProblem(phoneProblemText(e.code));
    }
  }
}

/// What to tell a person about the Firebase problem [code].
String phoneProblemText(String code) => switch (code) {
  'invalid-phone-number' => tr('Please enter a valid mobile number.'),
  'invalid-verification-code' ||
  'invalid-credential' ||
  'session-expired' ||
  'code-expired' => tr('Invalid or expired OTP'),
  'too-many-requests' => tr(
    'Too many tries for this number. Please try again after a few hours.',
  ),
  'network-request-failed' => tr(
    'Could not reach Vidhi. Check your internet and try again.',
  ),
  _ => tr('Could not send the OTP. Please try again shortly.'),
};
