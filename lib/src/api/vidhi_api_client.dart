import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class ApiException implements Exception {
  final int? statusCode;
  final String message;
  final bool isNetworkError;

  const ApiException(this.message, {this.statusCode, this.isNetworkError = false});

  @override
  String toString() => message;
}

class VidhiApiClient {
  static const _tokenKey = 'vidhi_jwt_token';
  static const _langKey = 'vidhi_preferred_lang';
  static const _cityKey = 'vidhi_city_id';
  static const _termsKey = 'vidhi_terms_accepted_v1';
  static const _notifKey = 'vidhi_notifications_enabled';
  static const _reminderKey = 'vidhi_reminders_enabled';

  final String baseUrl;
  final http.Client _client;
  final FlutterSecureStorage _secureStorage;
  String? _cachedToken;

  VidhiApiClient({
    String? baseUrl,
    http.Client? client,
    FlutterSecureStorage? secureStorage,
  })  : baseUrl = baseUrl ?? _defaultBaseUrl(),
        _client = client ?? http.Client(),
        _secureStorage = secureStorage ?? const FlutterSecureStorage();

  static String _defaultBaseUrl() {
    const defined = String.fromEnvironment('API_BASE_URL');
    if (defined.isNotEmpty) return defined;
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

  Future<void> setToken(String token) async {
    _cachedToken = token;
    await _secureStorage.write(key: _tokenKey, value: token);
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_tokenKey);
  }

  Future<void> clearToken() async {
    _cachedToken = null;
    try {
      await _secureStorage.delete(key: _tokenKey);
    } catch (_) {}
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_tokenKey);
  }

  Future<String> getLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_langKey) ?? 'hi';
  }

  Future<void> setLanguage(String lang) async {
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
        .replaceAll(RegExp(r'[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}'), '[EMAIL_REDACTED]')
        .replaceAll(RegExp(r'\+?\d{10,13}'), '[PHONE_REDACTED]')
        .replaceAll(RegExp(r'\b[A-Z]{5}\d{4}[A-Z]\b'), '[PAN_REDACTED]');
  }

  Future<bool> getNotificationsEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_notifKey) ?? true;
  }

  Future<void> setNotificationsEnabled(bool enabled) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_notifKey, enabled);
  }

  Future<bool> getRemindersEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_reminderKey) ?? true;
  }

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

  Future<dynamic> delete(String path) => _request('DELETE', path);

  Future<dynamic> _request(
    String method,
    String path, {
    Map<String, dynamic>? body,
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
        case 'GET':
          res = await _client.get(uri, headers: headers);
        case 'POST':
          res = await _client.post(uri, headers: headers, body: encoded);
        case 'PATCH':
          res = await _client.patch(uri, headers: headers, body: encoded);
        case 'PUT':
          res = await _client.put(uri, headers: headers, body: encoded);
        case 'DELETE':
          res = await _client.delete(uri, headers: headers);
        default:
          throw ApiException('Unsupported HTTP method: $method');
      }

      if (res.statusCode >= 200 && res.statusCode < 300) {
        if (res.body.isEmpty) return null;
        return jsonDecode(res.body);
      }

      String msg = 'Request failed (${res.statusCode})';
      try {
        final decoded = jsonDecode(res.body);
        if (decoded is Map<String, dynamic> && decoded['message'] != null) {
          final m = decoded['message'];
          msg = m is List ? m.join(', ') : m.toString();
        }
      } catch (_) {}
      throw ApiException(msg, statusCode: res.statusCode);
    } on SocketException {
      throw const ApiException(
        'No internet connection. Please check your network and retry.',
        isNetworkError: true,
      );
    } on http.ClientException {
      throw const ApiException(
        'Unable to reach Vidhi server. Please try again.',
        isNetworkError: true,
      );
    }
  }
}
