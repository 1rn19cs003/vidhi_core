import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vidhi_core/vidhi_core.dart';

void main() {
  const channel = MethodChannel('plugins.it_nomads.com/flutter_secure_storage');
  late Map<String, String> saved;
  late bool unreadable;
  late List<String> calls;
  late VidhiApiClient api;

  setUp(() {
    saved = {};
    unreadable = false;
    calls = [];
    SharedPreferences.setMockInitialValues({});
    TestWidgetsFlutterBinding.ensureInitialized().defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (call) async {
          final args = call.arguments as Map;
          final key = args['key'] as String?;
          switch (call.method) {
            case 'read':
              if (unreadable) throw PlatformException(code: 'unreadable');
              return saved[key];
            case 'write':
              saved[key!] = args['value'] as String;
            case 'delete':
              saved.remove(key);
          }
          return null;
        });
    api = VidhiApiClient(
      baseUrl: 'http://test/v1',
      client: MockClient((req) async {
        final auth = req.headers['Authorization'] ?? 'no token';
        calls.add('${req.url.path} $auth');
        if (req.url.path == '/v1/auth/refresh') {
          return http.Response(
            '{"accessToken":"new","refreshToken":"r2"}',
            200,
          );
        }
        return auth == 'Bearer new'
            ? http.Response('{"ok":true}', 200)
            : http.Response('{"message":"expired"}', 401);
      }),
    );
  });

  test('an expired sign-in is renewed and the request is sent again', () async {
    await api.setToken('old', refreshToken: 'r1');
    expect(await api.get('/bookings'), {'ok': true});
    expect(calls, [
      '/v1/bookings Bearer old',
      '/v1/auth/refresh no token',
      '/v1/bookings Bearer new',
    ]);
  });

  test(
    'a sign-in the phone cannot read any more counts as signed out',
    () async {
      await api.setToken('old', refreshToken: 'r1');
      unreadable = true;
      await expectLater(
        api.get('/bookings'),
        throwsA(
          isA<ApiException>().having((e) => e.statusCode, 'statusCode', 401),
        ),
      );
      expect(calls, ['/v1/bookings Bearer old']);
    },
  );

  group('a refused sign-in', () {
    VidhiApiClient answering(int status, String body) => VidhiApiClient(
      baseUrl: 'http://test/v1',
      client: MockClient(
        (req) async => req.url.path == '/v1/auth/refresh'
            ? http.Response('{}', 401)
            : http.Response(body, status),
      ),
    );

    test('ends the session and tells the app', () async {
      final api = answering(401, '{"message":"expired"}');
      await api.setToken('old', refreshToken: 'r1');
      var told = 0;
      api.onSignedOut = () => told++;
      await expectLater(api.get('/bookings'), throwsA(isA<ApiException>()));
      expect(told, 1);
      expect(await api.getToken(), isNull);
      expect(api.suspension.value, isNull);
    });

    test('of a suspended account keeps the reason and our contact', () async {
      final api = answering(
        403,
        '{"code":"ACCOUNT_SUSPENDED","message":"Your account is suspended. Please contact our support team.",'
        '"reason":"Three false reports","support":{"phone":"+918000000000","whatsapp":null,"email":null}}',
      );
      await api.setToken('old', refreshToken: 'r1');
      var told = 0;
      api.onSignedOut = () => told++;
      await expectLater(
        api.get('/bookings'),
        throwsA(
          isA<ApiException>().having(
            (e) => e.code,
            'code',
            'ACCOUNT_SUSPENDED',
          ),
        ),
      );
      expect(told, 1);
      expect(api.suspension.value?.reason, 'Three false reports');
      expect(vidhiSupport.value.phone, '+918000000000');
      expect(await api.getToken(), isNull);
    });

    test('for one page only does not sign the person out', () async {
      final api = answering(403, '{"message":"Access denied to this booking"}');
      await api.setToken('old', refreshToken: 'r1');
      api.onSignedOut = () => fail('still signed in');
      await expectLater(api.get('/bookings/1'), throwsA(isA<ApiException>()));
      expect(await api.getToken(), 'old');
    });
  });

  test('versions are compared number by number', () {
    expect(isVidhiVersionOutdated('1.9.0', '1.10.0'), isTrue);
    expect(isVidhiVersionOutdated('1.10.0', '1.9.9'), isFalse);
    expect(isVidhiVersionOutdated('1.1', '1.1.0'), isFalse);
  });
}
