import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../i18n/vidhi_text.dart';
import 'app_policy.dart';
import 'vidhi_transfer.dart';

class ApiException implements Exception {
  final int? statusCode;
  final String message;
  final bool isNetworkError;

  /// The server's name for this problem, such as `ACCOUNT_SUSPENDED`.
  final String? code;

  const ApiException(
    this.message, {
    this.statusCode,
    this.isNetworkError = false,
    this.code,
  });

  @override
  String toString() => message;
}

/// The user stopped the request before an answer came.
class VidhiCancelled extends ApiException {
  const VidhiCancelled() : super('Cancelled');
}

class VidhiApiClient {
  static const _tokenKey = 'vidhi_jwt_token';
  static const _refreshKey = 'vidhi_refresh_token';
  static const _langKey = 'vidhi_preferred_lang';
  static const _cityKey = 'vidhi_city_id';
  static const _termsKey = 'vidhi_terms_accepted_v1';
  static const _notifKey = 'vidhi_notifications_enabled';
  static const _reminderKey = 'vidhi_reminders_enabled';

  final String baseUrl;
  final http.Client _client;
  final FlutterSecureStorage _secureStorage;
  String? _cachedToken;
  Future<bool>? _refreshing;

  /// Called when the server no longer accepts the sign-in. The saved sign-in is already removed,
  /// so the app only has to show its sign-in page.
  VoidCallback? onSignedOut;

  /// Set when the server says the account is suspended; the sign-in page shows it.
  final ValueNotifier<VidhiSuspension?> suspension = ValueNotifier(null);

  VidhiApiClient({
    String? baseUrl,
    http.Client? client,
    FlutterSecureStorage? secureStorage,
  }) : baseUrl = baseUrl ?? _defaultBaseUrl(),
       _client = client ?? http.Client(),
       _secureStorage = secureStorage ?? const FlutterSecureStorage();

  static String _defaultBaseUrl() {
    const defined = String.fromEnvironment('API_BASE_URL');
    if (defined.isNotEmpty) return defined;
    // A release build must never point at a developer machine.
    if (kReleaseMode) return 'https://vidhi-fivl.onrender.com/v1';
    if (!kIsWeb && Platform.isAndroid) {
      return 'http://10.0.2.2:4000/v1';
    }
    return 'http://localhost:4000/v1';
  }

  Future<String?> getToken() async {
    if (_cachedToken != null) return _cachedToken;
    String? token;
    try {
      token = await _secureStorage.read(key: _tokenKey);
    } catch (_) {
      // Fall back to legacy SharedPreferences only for migration if keystore read fails
    }
    if (token == null) {
      final prefs = await SharedPreferences.getInstance();
      final legacy = prefs.getString(_tokenKey);
      if (legacy != null) {
        token = legacy;
        try {
          await _secureStorage.write(key: _tokenKey, value: legacy);
          await prefs.remove(_tokenKey);
        } catch (_) {}
      }
    }
    _cachedToken = token;
    return _cachedToken;
  }

  /// Public policy pages served by the API: privacy, terms, account-deletion.
  String legalUrl(String page) => '$baseUrl/legal/$page';

  Future<void> setToken(String token, {String? refreshToken}) async {
    _cachedToken = token;
    await _secureStorage.write(key: _tokenKey, value: token);
    if (refreshToken != null) {
      await _secureStorage.write(key: _refreshKey, value: refreshToken);
    }
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_tokenKey);
  }

  Future<void> clearToken() async {
    _cachedToken = null;
    try {
      await _secureStorage.delete(key: _tokenKey);
      await _secureStorage.delete(key: _refreshKey);
    } catch (_) {}
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_tokenKey);
  }

  Future<String> getLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    return vidhiLanguage.value = prefs.getString(_langKey) ?? 'hi';
  }

  /// Switches the whole app at once and remembers the choice.
  Future<void> setLanguage(String lang) async {
    vidhiLanguage.value = lang;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_langKey, lang);
  }

  Future<String?> getCityId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_cityKey);
  }

  Future<void> setCityId(String cityId) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_cityKey, cityId);
  }

  Future<bool> hasAcceptedTerms() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_termsKey) ?? false;
  }

  Future<void> setAcceptedTerms(bool accepted) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_termsKey, accepted);
  }

  /// Sends a PII-free funnel analytics event to the backend without throwing.
  Future<void> trackFunnelEvent({
    required String event,
    String? cityId,
    String? pujaId,
    String platform = 'unknown',
  }) async {
    try {
      await post('/analytics/events', {
        'event': event,
        if (cityId != null && cityId.isNotEmpty) 'cityId': cityId,
        if (pujaId != null && pujaId.isNotEmpty) 'pujaId': pujaId,
        'platform': platform,
      });
    } catch (_) {
      // Analytics must never interrupt user journeys.
    }
  }

  /// Scrubs phone numbers, emails, and 12-digit IDs/PAN strings before logging.
  static String redactPiiForLog(String input) {
    return input
        .replaceAll(
          RegExp(r'[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}'),
          '[EMAIL_REDACTED]',
        )
        .replaceAll(RegExp(r'\+?\d{10,13}'), '[PHONE_REDACTED]')
        .replaceAll(RegExp(r'\b[A-Z]{5}\d{4}[A-Z]\b'), '[PAN_REDACTED]');
  }

  /// Reads the oldest version of [app] (`customer` or `pandit`) that still works, and fills
  /// [vidhiSupport]. Returns null when the server cannot be reached.
  Future<String?> loadAppPolicy(String app) async {
    try {
      final policy =
          await get('/config/app-version?app=$app') as Map<String, dynamic>;
      vidhiSupport.value = VidhiSupport.fromJson(
        policy['support'] as Map<String, dynamic>?,
      );
      final version = policy['minVersion'] as String?;
      return version == null || version.isEmpty ? null : version;
    } catch (_) {
      return null;
    }
  }

  @Deprecated('Nothing reads this switch: booking messages are always shown')
  Future<bool> getNotificationsEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_notifKey) ?? true;
  }

  @Deprecated('Nothing reads this switch: booking messages are always shown')
  Future<void> setNotificationsEnabled(bool enabled) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_notifKey, enabled);
  }

  @Deprecated('Nothing reads this switch: booking messages are always shown')
  Future<bool> getRemindersEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_reminderKey) ?? true;
  }

  @Deprecated('Nothing reads this switch: booking messages are always shown')
  Future<void> setRemindersEnabled(bool enabled) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_reminderKey, enabled);
  }

  Future<dynamic> get(String path) => _request('GET', path);

  Future<dynamic> post(String path, [Map<String, dynamic>? body]) =>
      _request('POST', path, body: body);

  Future<dynamic> patch(String path, [Map<String, dynamic>? body]) =>
      _request('PATCH', path, body: body);

  Future<dynamic> put(String path, [Map<String, dynamic>? body]) =>
      _request('PUT', path, body: body);

  /// Sends [body] while [transfer] reports progress; throws [VidhiCancelled] when it is stopped.
  Future<dynamic> send(
    String method,
    String path,
    Map<String, dynamic> body,
    VidhiTransfer transfer,
  ) => _request(method, path, body: body, transfer: transfer);

  Future<dynamic> delete(String path) => _request('DELETE', path);

  /// Downloads a protected file (such as a Pandit's photo) with the signed-in token.
  Future<Uint8List> getBytes(String path, {bool allowRefresh = true}) async {
    final token = await getToken();
    final res = await _client
        .get(
          Uri.parse('$baseUrl$path'),
          headers: {if (token != null) 'Authorization': 'Bearer $token'},
        )
        .timeout(_timeout);
    if (res.statusCode == 401 && allowRefresh && await _refreshSession()) {
      return getBytes(path, allowRefresh: false);
    }
    if (res.statusCode >= 300) {
      throw ApiException(
        tr('Could not load the file ({0})', [res.statusCode]),
        statusCode: res.statusCode,
      );
    }
    return res.bodyBytes;
  }

  /// Access tokens last an hour. Swaps the refresh token for a new pair so the
  /// user stays signed in; concurrent callers share one attempt.
  Future<bool> _refreshSession() {
    return _refreshing ??= () async {
      try {
        String? refreshToken;
        try {
          refreshToken = await _secureStorage.read(key: _refreshKey);
        } catch (_) {
          // The phone can no longer read its saved sign-in: ask to sign in again.
        }
        if (refreshToken == null) return false;
        final res = await _client
            .post(
              Uri.parse('$baseUrl/auth/refresh'),
              headers: const {'Content-Type': 'application/json'},
              body: jsonEncode({'refreshToken': refreshToken}),
            )
            .timeout(_timeout);
        if (res.statusCode >= 500) {
          throw ApiException(
            tr('Vidhi server is busy. Please try again.'),
            isNetworkError: true,
          );
        }
        if (res.statusCode >= 300) return false;
        final data = jsonDecode(res.body) as Map<String, dynamic>;
        await setToken(
          data['accessToken'] as String,
          refreshToken: data['refreshToken'] as String?,
        );
        return true;
      } finally {
        _refreshing = null;
      }
    }();
  }

  // A sleeping free-tier server can take most of a minute to wake up.
  static const _timeout = Duration(seconds: 60);

  /// Sends in pieces. Gives up only after [_timeout] without any progress, so a
  /// large photo on a slow network is not cut off halfway.
  Future<http.Response> _sendTracked(
    String method,
    Uri uri,
    Map<String, String> headers,
    String body,
    VidhiTransfer transfer,
  ) async {
    final stop = Completer<void>();
    final failed = Completer<http.Response>();
    void end(Exception reason) {
      if (!stop.isCompleted) stop.complete();
      if (!failed.isCompleted) failed.completeError(reason);
    }

    unawaited(transfer.whenCancelled.then((_) => end(const VidhiCancelled())));
    Timer waitForProgress() =>
        Timer(_timeout, () => end(TimeoutException('No progress', _timeout)));
    var stalled = waitForProgress();
    transfer.progress.value = 0;
    final request = VidhiTransferRequest(
      method,
      uri,
      body: utf8.encode(body),
      abortTrigger: stop.future,
      onProgress: (sent) {
        if (failed.isCompleted) return;
        stalled.cancel();
        stalled = waitForProgress();
        transfer.progress.value = sent;
      },
    )..headers.addAll(headers);
    try {
      return await Future.any([
        _client.send(request).then(http.Response.fromStream),
        failed.future,
      ]);
    } finally {
      stalled.cancel();
    }
  }

  Future<dynamic> _request(
    String method,
    String path, {
    Map<String, dynamic>? body,
    VidhiTransfer? transfer,
    bool allowRefresh = true,
  }) async {
    final token = await getToken();
    final uri = Uri.parse('$baseUrl$path');
    final headers = <String, String>{
      'Content-Type': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };

    try {
      late http.Response res;
      final encoded = body != null ? jsonEncode(body) : null;
      switch (method) {
        case _ when transfer != null:
          if (transfer.cancelled) throw const VidhiCancelled();
          res = await _sendTracked(
            method,
            uri,
            headers,
            encoded ?? '',
            transfer,
          );
        case 'GET':
          res = await _client.get(uri, headers: headers).timeout(_timeout);
        case 'POST':
          res = await _client
              .post(uri, headers: headers, body: encoded)
              .timeout(_timeout);
        case 'PATCH':
          res = await _client
              .patch(uri, headers: headers, body: encoded)
              .timeout(_timeout);
        case 'PUT':
          res = await _client
              .put(uri, headers: headers, body: encoded)
              .timeout(_timeout);
        case 'DELETE':
          res = await _client.delete(uri, headers: headers).timeout(_timeout);
        default:
          throw ApiException('Unsupported HTTP method: $method');
      }

      if (res.statusCode >= 200 && res.statusCode < 300) {
        if (res.body.isEmpty) return null;
        return jsonDecode(res.body);
      }

      if (res.statusCode == 401 &&
          allowRefresh &&
          token != null &&
          !path.startsWith('/auth/otp') &&
          await _refreshSession()) {
        return await _request(
          method,
          path,
          body: body,
          transfer: transfer,
          allowRefresh: false,
        );
      }

      String msg = tr('Request failed ({0})', [res.statusCode]);
      Map<String, dynamic> answer = const {};
      try {
        answer = jsonDecode(res.body) as Map<String, dynamic>;
        final m = answer['message'];
        if (m != null) msg = trServer(m is List ? m.join(', ') : m.toString());
      } catch (_) {}
      final code = answer['code'] as String?;
      if (code == 'ACCOUNT_SUSPENDED') {
        final support = answer['support'];
        if (support is Map<String, dynamic>) {
          vidhiSupport.value = VidhiSupport.fromJson(support);
        }
        suspension.value = VidhiSuspension(answer['reason'] as String?);
      }
      if (token != null &&
          (code == 'ACCOUNT_SUSPENDED' ||
              (res.statusCode == 401 && !path.startsWith('/auth/otp')))) {
        await clearToken();
        onSignedOut?.call();
      }
      throw ApiException(msg, statusCode: res.statusCode, code: code);
    } on SocketException {
      throw ApiException(
        tr('Could not reach Vidhi. Check your internet and try again.'),
        isNetworkError: true,
      );
    } on TimeoutException {
      throw ApiException(
        tr('Vidhi server is taking too long. Please try again.'),
        isNetworkError: true,
      );
    } on http.ClientException {
      throw ApiException(
        tr('Unable to reach Vidhi server. Please try again.'),
        isNetworkError: true,
      );
    }
  }
}
