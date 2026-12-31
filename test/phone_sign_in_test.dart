import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vidhi_core/vidhi_core.dart';

class FakeVerifier implements VidhiPhoneVerifier {
  final sentTo = <String>[];
  final confirmed = <String>[];
  Map<String, dynamic>? settings;
  VidhiPhoneProblem? problem;
  Completer<void>? sending;
  late void Function(String proof) onVerified;

  @override
  Future<void> sendCode(
    String phone, {
    required Map<String, dynamic> settings,
    required String language,
    required void Function(String proof) onVerified,
  }) async {
    if (problem case final p?) throw p;
    sentTo.add(phone);
    this.settings = settings;
    this.onVerified = onVerified;
    await sending?.future;
  }

  @override
  Future<String> confirm(String code) async {
    confirmed.add(code);
    if (problem case final p?) throw p;
    return 'proof-$code';
  }
}

void main() {
  late FakeVerifier verifier;
  late List<(String, Map<String, dynamic>)> requests;
  late bool byFirebase;
  late int signedIn;
  late VidhiApiClient api;

  setUp(() {
    verifier = FakeVerifier();
    requests = [];
    byFirebase = true;
    signedIn = 0;
    SharedPreferences.setMockInitialValues({'vidhi_preferred_lang': 'en'});
    TestWidgetsFlutterBinding.ensureInitialized().defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('plugins.it_nomads.com/flutter_secure_storage'),
          (_) async => null,
        );
    api = VidhiApiClient(
      baseUrl: 'http://test/v1',
      client: MockClient((req) async {
        final path = req.url.path.replaceFirst('/v1', '');
        requests.add((path, jsonDecode(req.body) as Map<String, dynamic>));
        return http.Response(
          jsonEncode(
            path == '/auth/otp/request'
                ? {
                    'message': 'ok',
                    if (byFirebase) 'method': 'firebase',
                    if (byFirebase) 'firebase': {'projectId': 'p'},
                  }
                : {'accessToken': 'a', 'refreshToken': 'r'},
          ),
          201,
        );
      }),
    );
  });

  Future<void> open(WidgetTester tester, {String? firebaseApp}) async {
    tester.view.physicalSize = const Size(1200, 3000);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        home: OtpLoginScreen(
          api: api,
          appTitleKey: 'app_customer',
          showConsentCheckbox: false,
          firebaseApp: firebaseApp,
          phoneVerifier: verifier,
          onAuthenticated: () => signedIn++,
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).first, '9876543210');
  }

  Future<void> press(WidgetTester tester) async {
    await tester.tap(find.byType(VidhiButton));
    await tester.pumpAndSettle();
  }

  testWidgets('a code sent by Firebase is checked there, then by our server', (
    tester,
  ) async {
    await open(tester, firebaseApp: 'pandit');
    await press(tester);
    expect(requests.single.$2, {
      'phone': '+919876543210',
      'firebaseApp': 'pandit',
    });
    expect(verifier.sentTo, ['+919876543210']);
    expect(verifier.settings, {'projectId': 'p'});

    await tester.enterText(find.byType(TextField).last, '123456');
    await press(tester);
    expect(requests.last.$1, '/auth/firebase/verify');
    expect(requests.last.$2['idToken'], 'proof-123456');
    expect(signedIn, 1);
  });

  testWidgets('a code sent by our server works as before', (tester) async {
    byFirebase = false;
    await open(tester, firebaseApp: 'customer');
    await press(tester);
    await tester.enterText(find.byType(TextField).last, '123456');
    await press(tester);
    expect(requests.last.$1, '/auth/otp/verify');
    expect(requests.last.$2['otp'], '123456');
    expect(verifier.sentTo, isEmpty);
    expect(signedIn, 1);
  });

  testWidgets('an app without Firebase does not mention it', (tester) async {
    byFirebase = false;
    await open(tester);
    await press(tester);
    expect(requests.single.$2, {'phone': '+919876543210'});
  });

  testWidgets('a phone that reads the SMS itself signs in once', (
    tester,
  ) async {
    verifier.sending = Completer();
    await open(tester, firebaseApp: 'customer');
    await tester.tap(find.byType(VidhiButton));
    await tester.pump(const Duration(milliseconds: 100));
    verifier.onVerified('auto');
    verifier.onVerified('auto');
    verifier.sending!.complete();
    await tester.pumpAndSettle();
    expect(requests.last.$2['idToken'], 'auto');
    expect(requests, hasLength(2));
    expect(signedIn, 1);
  });

  testWidgets('proof for a number that was changed meanwhile is not used', (
    tester,
  ) async {
    await open(tester, firebaseApp: 'customer');
    await press(tester);
    await tester.enterText(find.byType(TextField).first, '9876543211');
    await tester.pumpAndSettle();
    verifier.onVerified('auto');
    await tester.pumpAndSettle();
    expect(requests, hasLength(1));
    expect(signedIn, 0);
  });

  testWidgets('a problem is shown and the person can try again', (
    tester,
  ) async {
    verifier.problem = const VidhiPhoneProblem('Too many tries');
    await open(tester, firebaseApp: 'customer');
    await press(tester);
    expect(find.text('Too many tries'), findsOneWidget);
    expect(find.byType(TextField), findsOneWidget);

    verifier.problem = null;
    await press(tester);
    expect(find.text('Too many tries'), findsNothing);
    expect(find.byType(TextField), findsNWidgets(2));
  });

  test('every Firebase problem has words in all three languages', () {
    addTearDown(() => vidhiLanguage.value = 'en');
    for (final code in [
      'invalid-phone-number',
      'invalid-verification-code',
      'session-expired',
      'too-many-requests',
      'network-request-failed',
      'app-not-authorized',
    ]) {
      final texts = {
        for (final language in ['en', 'hi', 'kn'])
          () {
            vidhiLanguage.value = language;
            return phoneProblemText(code);
          }(),
      };
      expect(texts, hasLength(3), reason: code);
    }
  });
}
