import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vidhi_core/vidhi_core.dart';

final _dot = base64Decode(
  'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR4nGNQWODwHwAD5AIA6TuhdwAAAABJRU5ErkJggg==',
);

void main() {
  testWidgets('shows the score on the photo, or New without reviews', (
    tester,
  ) async {
    vidhiLanguage.value = 'en';
    final api = VidhiApiClient(baseUrl: 'http://test');
    await tester.pumpWidget(
      MaterialApp(
        home: Row(
          children: [
            VidhiPanditAvatar(
              api: api,
              name: 'Ravi',
              rating: 4.56,
              ratingCount: 12,
            ),
            VidhiPanditAvatar(api: api, name: 'Mohan'),
          ],
        ),
      ),
    );
    expect(find.text('4.6'), findsOneWidget);
    expect(find.text('New'), findsOneWidget);
    expect(find.text('R'), findsOneWidget);
  });

  group('photos and the green tick', () {
    var asked = 0;
    VidhiApiClient client(int status) {
      asked = 0;
      SharedPreferences.setMockInitialValues({});
      TestWidgetsFlutterBinding.ensureInitialized().defaultBinaryMessenger
          .setMockMethodCallHandler(
            const MethodChannel('plugins.it_nomads.com/flutter_secure_storage'),
            (_) async => null,
          );
      return VidhiApiClient(
        baseUrl: 'http://test',
        client: MockClient((_) async {
          asked++;
          return http.Response.bytes(status == 200 ? _dot : const [], status);
        }),
      );
    }

    Future<void> show(WidgetTester tester, List<Widget> children) async {
      vidhiLanguage.value = 'en';
      await tester.pumpWidget(MaterialApp(home: Column(children: children)));
      for (var i = 0; i < 5; i++) {
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 10)),
        );
        await tester.pump();
      }
    }

    testWidgets('the photo replaces the letters and is asked for once', (
      tester,
    ) async {
      final api = client(200);
      await show(tester, [
        VidhiPanditAvatar(api: api, name: 'Ravi', photoUrl: '/p?v=1'),
        VidhiAvatarButton(
          name: 'Ravi Bhat',
          onTap: () {},
          api: api,
          photoUrl: '/p?v=1',
        ),
      ]);
      expect(find.text('R'), findsNothing);
      expect(find.text('RB'), findsNothing);
      expect(asked, 1);
    });

    testWidgets('the letters stay when the photo cannot be loaded', (
      tester,
    ) async {
      final api = client(404);
      await show(tester, [
        VidhiAvatarButton(
          name: 'Ravi Bhat',
          onTap: () {},
          api: api,
          photoUrl: '/p?v=2',
        ),
      ]);
      expect(find.text('RB'), findsOneWidget);
    });

    testWidgets('only a verified Pandit has the tick', (tester) async {
      final api = client(200);
      await show(tester, [
        VidhiPanditAvatar(api: api, name: 'A', verified: true),
        VidhiPanditAvatar(api: api, name: 'B'),
        VidhiAvatarButton(name: 'C', onTap: () {}, verified: true),
        VidhiAvatarButton(name: 'D', onTap: () {}),
        const VidhiVerifiedName('E', verified: true),
        const VidhiVerifiedName('F', verified: false),
      ]);
      expect(find.byType(VidhiVerifiedTick), findsNWidgets(3));
    });

    testWidgets('a long name leaves room for the tick', (tester) async {
      await show(tester, [
        SizedBox(
          width: 120,
          child: VidhiVerifiedName(
            'Venkatesh ' * 6,
            verified: true,
            style: const TextStyle(fontSize: 14),
          ),
        ),
      ]);
      expect(tester.takeException(), isNull);
      expect(find.byType(VidhiVerifiedTick), findsOneWidget);
    });
  });
}
