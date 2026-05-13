import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shoes_store/pages/login_page.dart';
import '../Model/product_model.dart';
import '../controller/auth_contoller.dart';
import '../helper/helper.dart';
import 'api_client.dart';

// class ApiService {
//   // Use 10.0.2.2 for Emulator, or your local IP (e.g., 192.168.1.5) for real devices
//   static const String baseUrl = 'http://10.1.37.11:3000/v1/api/product';

//   static Future<List<Product>> fetchProducts() async {
//     final prefs = await SharedPreferences.getInstance();
//     String? token = prefs.getString('token');

//     // 1. Initial attempt to fetch products
//     var response = await http.get(
//       Uri.parse("${Helper.baseUrl}/v1/api/product"),
//       headers: {
//         'Content-Type': 'application/json',
//         'Accept': 'application/json',
//         'Authorization': 'Bearer $token',
//       },
//     );

//    // Inside ApiService.fetchProducts()
// if (response.statusCode == 401 || response.body.contains("jwt expired")) {
//   print("Access token expired, attempting silent refresh...");

//   final authController = Get.find<AuthController>();
//   String? newToken = await authController.handleRefreshToken();

//   if (newToken != null) {
//     // Retry with the actual NEW token
//     response = await http.get(
//       Uri.parse("${Helper.baseUrl}/v1/api/product"),
//       headers: {
//         'Content-Type': 'application/json',
//         'Accept': 'application/json',
//         'Authorization': 'Bearer $newToken',
//       },
//     );
//   } else {
//     throw Exception('Session expired. Please log in again.');
//   }
// }// Inside ApiService.fetchProducts()
// if (response.statusCode == 401 || response.body.contains("jwt expired")) {
//   print("Access token expired, attempting silent refresh...");

//   final authController = Get.find<AuthController>();
//   String? newToken = await authController.handleRefreshToken();

//   if (newToken != null) {
//     // Retry with the actual NEW token
//     response = await http.get(
//       Uri.parse("${Helper.baseUrl}/v1/api/product"),
//       headers: {
//         'Content-Type': 'application/json',
//         'Accept': 'application/json',
//         'Authorization': 'Bearer $newToken',
//       },
//     );
//   } else {
//     throw Exception('Session expired. Please log in again.');
//   }
// }

//     // 4. Handle final result
//     if (response.statusCode == 200) {
//       final decoded = json.decode(response.body);
//       final List list = decoded['data']; 
//       return list.map((e) => Product.fromJson(e)).toList();
//     } else {
//       print("Error Status: ${response.statusCode}");
//       throw Exception('Failed to load products: ${response.body}');
//     }
//   }
// }


class ApiService {
  static Future<List<Product>> fetchProducts() async {

    final response =
        await ApiClient.get("${Helper.baseUrl}/v1/api/product/");

    if (response == null) {
      throw Exception("Session expired");
    }

    if (response.statusCode == 200) {
      final decoded = json.decode(response.body);
      final List list = decoded['data'];
      return list.map((e) => Product.fromJson(e)).toList();
    }

    throw Exception("Failed to load products");
  }
}
