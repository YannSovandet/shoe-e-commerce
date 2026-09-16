import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import '../controller/auth_contoller.dart';

class ApiClient {
  // Use a getter instead of a static final field so it doesn't resolve
  // AuthController before it's registered with GetX.
  static AuthController get auth => Get.find<AuthController>();

  static Map<String, String> _headers(String token) => {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      };

  /// Shared retry-on-401 logic for every HTTP verb.
  static Future<http.Response?> _withRefresh(
    Future<http.Response> Function(String token) request,
  ) async {
    var response = await request(auth.accessToken.value);

    final expired = response.statusCode == 401 ||
        response.body.contains("jwt expired");

    if (expired) {
      final newToken = await auth.handleRefreshToken();
      if (newToken == null) return null;
      response = await request(newToken);
    }

    return response;
  }

  static Future<http.Response?> get(String url) {
    return _withRefresh(
      (token) => http.get(Uri.parse(url), headers: _headers(token)),
    );
  }

  static Future<http.Response?> post(String url, Object body) {
    return _withRefresh(
      (token) => http.post(
        Uri.parse(url),
        headers: _headers(token),
        body: jsonEncode(body),
      ),
    );
  }

  static Future<http.Response?> put(String url, Object body) {
    return _withRefresh(
      (token) => http.put(
        Uri.parse(url),
        headers: _headers(token),
        body: jsonEncode(body),
      ),
    );
  }

  static Future<http.Response?> delete(String url) {
    return _withRefresh(
      (token) => http.delete(Uri.parse(url), headers: _headers(token)),
    );
  }
}