import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vidhi_core/vidhi_core.dart';

/// Every kind the server sends, by reader (`messages.ts` on the server).
const _kinds = {
  true: [
    'NEW_REQUEST', 'CONFIRMED', 'GIVEN_BY_STAFF', 'GIVEN_TO_OTHER', //
    'DATE_CHANGED', 'CANCELLED', 'CANCELLED_BY_STAFF', 'BEING_CHECKED',
    'REMINDER', 'REPORT_CLOSED', 'PAYOUT_SENT', 'APPROVED', 'SENT_BACK',
    'SUSPENDED',
  ],
  false: [
    'PAY_ADVANCE', 'CONFIRMED', 'PANDIT_FOUND', 'PANDIT_CANCELLED', //
    'CANCELLED_NO_PANDIT', 'CANCELLED_BY_STAFF', 'BEING_CHECKED', 'COMPLETED',
    'REMINDER', 'REPORT_CLOSED', 'REFUND_SENT',
  ],
};

void main() {
  setUp(() {
    vidhiLanguage.value = 'en';
    SharedPreferences.setMockInitialValues({});
    TestWidgetsFlutterBinding.ensureInitialized().defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('plugins.it_nomads.com/flutter_secure_storage'),
          (_) async => null,
        );
  });
  tearDown(() {
    vidhiLanguage.value = 'hi';
    vidhiSupport.value = const VidhiSupport();
  });

  VidhiApiClient answering(Object body) => VidhiApiClient(
    baseUrl: 'http://test/v1',
    client: MockClient((_) async => http.Response(jsonEncode(body), 200)),
  );

  test('every kind of message has words, in every language', () {
    for (final MapEntry(key: pandit, value: kinds) in _kinds.entries) {
      for (final kind in kinds) {
        final seen = <String?>{};
        for (final lang in ['en', 'hi', 'kn']) {
          vidhiLanguage.value = lang;
          seen.add(
            vidhiMessageText({'kind': kind, 'amountInr': 500}, pandit: pandit),
          );
        }
        expect(seen, hasLength(3), reason: kind);
        expect(seen, isNot(contains(null)), reason: kind);
      }
    }
    expect(
      vidhiMessageText({'kind': 'FROM_A_NEWER_SERVER'}, pandit: true),
      isNull,
    );
  });

  test('dates look the same everywhere', () {
    final at = DateTime(2027, 1, 5, 16);
    expect(vidhiDateTime(at.toIso8601String()), '5 Jan 2027 · 4:00 PM');
    expect(vidhiDateTime('soon'), 'soon');
  });

  testWidgets('the bell shows a dot until the messages are opened', (
    tester,
  ) async {
    String? opened;
    final api = answering([
      {
        'id': 'm1',
        'kind': 'PAY_ADVANCE',
        'at': '2027-01-01T04:30:00.000Z',
        'booking': {
          'id': 'b1',
          'code': 'VDH-1',
          'pujaStartTime': '2027-01-05T10:30:00.000Z',
          'pujaName': {'en': 'Griha Pravesh'},
        },
      },
      {
        'id': 'm0',
        'kind': 'FROM_A_NEWER_SERVER',
        'at': '2027-01-01T04:30:00.000Z',
      },
    ]);
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: VidhiMessagesButton(
            api: api,
            onOpenBooking: (id) async => opened = id,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(tester.widget<Badge>(find.byType(Badge)).isLabelVisible, isTrue);

    await tester.tap(find.byType(IconButton));
    await tester.pumpAndSettle();
    expect(find.textContaining('Pay the advance'), findsOneWidget);
    expect(find.byType(VidhiCard), findsOneWidget);
    await tester.tap(find.textContaining('Griha Pravesh'));
    expect(opened, 'b1');

    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(tester.widget<Badge>(find.byType(Badge)).isLabelVisible, isFalse);
  });

  testWidgets('a decision is shown with the money that comes back', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: VidhiReportDecisions(
            booking: {
              'openReport': 'TEAM',
              'reports': [
                {'status': 'OPEN', 'mine': true, 'decision': null},
                {
                  'status': 'RESOLVED',
                  'mine': true,
                  'decision': 'We called both.',
                  'refundInr': 500,
                },
              ],
            },
          ),
        ),
      ),
    );
    expect(
      find.text('Our team is checking this booking and may call you.'),
      findsOneWidget,
    );
    expect(
      find.text('We called both.\n₹500 goes back to you.'),
      findsOneWidget,
    );
    expect(find.byType(VidhiNotice), findsNWidgets(2));
  });

  testWidgets('support shows only the contacts that are set', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: VidhiSupportCard())),
    );
    expect(find.text('Need help?'), findsNothing);
    vidhiSupport.value = const VidhiSupport(phone: '+918000000000');
    await tester.pump();
    expect(find.text('Need help?'), findsOneWidget);
    expect(find.text('Call us'), findsOneWidget);
    expect(find.text('Email us'), findsNothing);
  });
}
