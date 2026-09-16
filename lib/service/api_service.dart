import 'dart:convert';

import '../Model/product_model.dart';
import '../helper/helper.dart';
import 'api_client.dart';

class ApiService {
  static Future<List<Product>> fetchProducts() async {
    final response =
        await ApiClient.get("${Helper.baseUrl}/api/product/get");

    if (response == null) {
      throw Exception("Session expired");
    }

    if (response.statusCode == 200) {
      Map<String, dynamic> decoded = {};
      try {
        decoded = json.decode(response.body);
      } catch (_) {
        throw Exception("Invalid response format");
      }

      final data = decoded['data'];
      if (data is List) {
        return data.map((e) => Product.fromJson(e)).toList();
      }
    }

    throw Exception("Failed to load products (${response.statusCode})");
  }
}