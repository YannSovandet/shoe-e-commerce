import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import '../controller/auth_contoller.dart';

class ApiClient {
  static final AuthController auth = Get.find<AuthController>();

  static Future<http.Response?> get(String url) async {
    String token = auth.accessToken.value;

    var response = await http.get(
      Uri.parse(url),
      headers: _headers(token),
    );
    /// auto refresh
    if (response.statusCode == 401 ||
        response.body.contains("jwt expired")) {

      final newToken = await auth.handleRefreshToken();

      if (newToken == null) return null;

      response = await http.get(
        Uri.parse(url),
        headers: _headers(newToken),
      );
    }

    return response;
  }

  static Map<String, String> _headers(String token) => {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      };
}
