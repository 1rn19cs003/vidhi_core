import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vidhi_core/vidhi_core.dart';

void main() {
  setUp(() {
    vidhiLanguage.value = 'en';
    SharedPreferences.setMockInitialValues({});
  });

  test(
    'a full address is saved as one line and read back into the same boxes',
    () {
      final form = VidhiAddressForm()
        ..flat.text = '304'
        ..floor.text = '3'
        ..block.text = 'Block B'
        ..building.text = 'Sunrise, Apartments'
        ..street.text = '4th Cross, HSR Layout'
        ..landmark.text = 'near Ganesh Temple';
      const line =
          'No. 304, Floor 3, Block B, Building Sunrise Apartments, 4th Cross, HSR Layout, Near Ganesh Temple';
      expect(form.line, line);
      final again = VidhiAddressForm(line);
      expect(again.building.text, 'Sunrise Apartments');
      expect(again.street.text, '4th Cross, HSR Layout');
      expect(again.landmark.text, 'Ganesh Temple');
      expect(again.line, line);
    },
  );

  test(
    'an older one-line address stays whole, and an incomplete one is refused',
    () {
      final form = VidhiAddressForm('5 Temple Street, Indiranagar');
      expect(form.street.text, '5 Temple Street, Indiranagar');
      expect(form.line, '5 Temple Street, Indiranagar');
      expect(form.error, isNotNull);
      form.flat.text = '5';
      expect(form.error, isNull);
      form.street.text = ' ';
      expect(form.error, isNotNull);
    },
  );

  test('PAN is checked for length, order and a person as holder', () {
    expect(vidhiDocumentError('PAN', 'ABCPE1234F'), isNull);
    expect(vidhiDocumentError('PAN', 'ABCPE123'), contains('You entered 8'));
    expect(vidhiDocumentError('PAN', 'ABCP11234F'), contains('5 letters'));
    expect(vidhiDocumentError('PAN', 'ABCCE1234F'), contains('fourth letter'));
    expect(
      const VidhiCapitals()
          .formatEditUpdate(
            TextEditingValue.empty,
            const TextEditingValue(text: 'abcpe1234f'),
          )
          .text,
      'ABCPE1234F',
    );
    expect(vidhiMobile('+91 98450-12345'), '9845012345');
    expect(vidhiMobile('12345'), isNull);
  });

  group('sending with progress', () {
    setUp(() {
      TestWidgetsFlutterBinding.ensureInitialized().defaultBinaryMessenger
          .setMockMethodCallHandler(
            const MethodChannel('plugins.it_nomads.com/flutter_secure_storage'),
            (_) async => null,
          );
    });

    test(
      'a real upload reports progress and arrives complete',
      () => HttpOverrides.runZoned(() async {
        final server = await HttpServer.bind('127.0.0.1', 0);
        server.listen((req) async {
          final body =
              jsonDecode(await utf8.decodeStream(req)) as Map<String, dynamic>;
          req.response.write(
            jsonEncode({'length': (body['file'] as String).length}),
          );
          await req.response.close();
        });
        final transfer = VidhiTransfer();
        final seen = <double>[];
        transfer.progress.addListener(() => seen.add(transfer.progress.value));
        final api = VidhiApiClient(
          baseUrl: 'http://127.0.0.1:${server.port}',
          client: http.Client(),
        );
        final result = await api.send('POST', '/x', {
          'file': 'a' * 400000,
        }, transfer);
        expect(result, {'length': 400000});
        expect(seen.length, greaterThan(10));
        expect(seen.last, 1);
        await server.close(force: true);
      }, createHttpClient: (c) => _realClient(c)),
    );

    test('Cancel stops the wait at once', () async {
      final transfer = VidhiTransfer();
      final api = VidhiApiClient(
        baseUrl: 'http://test',
        client: MockClient((_) => Completer<http.Response>().future),
      );
      final sending = api.send('POST', '/x', {'a': 1}, transfer);
      Timer(const Duration(milliseconds: 20), transfer.cancel);
      await expectLater(sending, throwsA(isA<VidhiCancelled>()));
    });
  });

  testWidgets('the terms can be accepted only after reading to the end', (
    tester,
  ) async {
    final consent = VidhiTermsConsent()..agreed = true;
    expect(consent.agreed, isFalse, reason: 'unread terms cannot be accepted');
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () =>
                showVidhiTermsSheet(context, pandit: true, consent: consent),
            child: const Text('open'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(find.textContaining('I will arrive on time.'), findsOneWidget);
    CheckboxListTile box() => tester.widget(find.byType(CheckboxListTile));
    expect(box().onChanged, isNull);
    await tester.drag(
      find.byType(SingleChildScrollView),
      const Offset(0, -5000),
    );
    await tester.pumpAndSettle();
    expect(box().onChanged, isNotNull);
    await tester.tap(find.byType(CheckboxListTile));
    await tester.pump();
    await tester.tap(find.text('Agree and continue'));
    await tester.pumpAndSettle();
    expect(consent.agreed, isTrue);
  });

  test("a reviewer's note names the document in words people use", () {
    expect(
      vidhiReviewNote('PHOTO: Face is not clear: use daylight'),
      'Your selfie: Face is not clear: use daylight',
    );
    expect(
      vidhiReviewNote('BANK ACCOUNT: wrong name'),
      'Bank account: wrong name',
    );
    expect(vidhiReviewNote('Please call us'), 'Please call us');
  });
}

/// The test binding blocks network calls; this test talks to its own local server.
HttpClient _realClient(SecurityContext? context) =>
    _NoOverrides().createHttpClient(context);

class _NoOverrides extends HttpOverrides {}
