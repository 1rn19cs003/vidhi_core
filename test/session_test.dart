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
}
