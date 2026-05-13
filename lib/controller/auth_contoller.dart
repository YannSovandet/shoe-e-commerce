import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shoes_store/controller/cart_controller.dart';
import 'package:shoes_store/controller/histrory_controller.dart';
import 'package:shoes_store/controller/product_controller.dart';
import 'package:shoes_store/pages/login_page.dart';
import '../Model/user_model.dart';
import '../helper/helper.dart';
import '../pages/home_page.dart';
import 'profile_controller.dart';

class AuthController extends GetxController {

  final cartController = Get.put(CartController());
  final productController = Get.put(ProductController());
  ProfileController profileController = Get.put(ProfileController());

var isLoading = false.obs;
var accessToken = ''.obs;

  @override
  void onInit() {
    super.onInit();
    loadToken();
    
  }

 Future<void> getUser() async {
    var response = await _authorizedGet(
      '${Helper.baseUrl}/v1/api/user',
    );

    if (response != null) {
      print("User data: ${response.body}");
    }
  }

   Future<void> loadToken() async {
    final prefs = await SharedPreferences.getInstance();
    accessToken.value = prefs.getString('token') ?? '';
  }



  Future<http.Response?> _authorizedGet(String url) async {
    var response = await http.get(
      Uri.parse(url),
      headers: {
        'Authorization': 'Bearer ${accessToken.value}',
        'Content-Type': 'application/json',
      },
    );

    // Token expired → refresh
    if (response.statusCode == 401) {
      final newToken = await handleRefreshToken();

      if (newToken != null) {
        response = await http.get(
          Uri.parse(url),
          headers: {
            'Authorization': 'Bearer $newToken',
            'Content-Type': 'application/json',
          },
        );
      } else {
        return null;
      }
    }

    return response;
  }

  Future<String?> handleRefreshToken() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final refreshToken = prefs.getString('refreshToken');

      if (refreshToken == null) {
        logout();
        return null;
      }

      final response = await http.post(
        Uri.parse('${Helper.baseUrl}/v1/api/auth/refresh-token'),
        headers: {
          'Authorization': 'Bearer $refreshToken',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final newToken = data['data']['tokens']['accessToken'];

        accessToken.value = newToken;
        await prefs.setString('token', newToken);

        print("New Token Generated: $newToken");
       await Get.find<ProductController>().fetchProducts();
      await Get.find<CartController>().loadCartItems();
      await Get.find<ProductController>().loadFavorite();
      await Get.find<HistoryController>().fetchOrders();
      await Get.find<ProfileController>().loadUserData();
        return newToken;
      } else {
        logout();
        return null;
      }
    } catch (e) {
      print("Refresh error: $e");
      return null;
    }
  }
  Future<void> login(String email, String password) async {
    try {
      isLoading.value = true;

      final response = await http.post(
        Uri.parse('${Helper.baseUrl}/v1/api/auth/login'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'email': email,
          'password_hash': password,
        }),
      );

      final data = jsonDecode(response.body);

    if (response.statusCode == 200 && data['success'] == true) {
  final prefs = await SharedPreferences.getInstance();

  final user = UserModel.fromJson(data['data']);

  // Save tokens
  await prefs.setString(
      'accessToken', data['data']['tokens']['accessToken']);
  await prefs.setString(
      'refreshToken', data['data']['tokens']['refreshToken']);

  //  Save user info
  await prefs.setInt('user_id', user.id);
  await prefs.setString('user_email', user.email);
  await prefs.setString('first_name', user.firstName);
  await prefs.setString('last_name', user.lastName);
 if (Get.isRegistered<ProfileController>()) {
    Get.find<ProfileController>().loadUserData();
  }
  // Trigger other fetches
  await Get.find<ProductController>().fetchProducts();
 await Get.find<CartController>().loadCartItems();
 await Get.find<HistoryController>().fetchOrders();
 await Get.find<ProductController>().loadFavorite();
  Get.offAll(() => HomePage());
}
 else {
        Get.snackbar('Error', data['message'] ?? 'Login failed');
      }
    } catch (e) {
      Get.snackbar('Error', 'Connection error');
    } finally {
      isLoading.value = false;
    }
  }



   Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    accessToken.value = '';
    Get.offAll(() => LoginPage());
  }


  Future<void> register(String fullName, String email, String password) async {
    try {
      isLoading.value = true;

      List<String> nameParts = fullName.trim().split(' ');

      String firstName = nameParts.isNotEmpty ? nameParts[0] : "User";

      String lastName =
          nameParts.length > 1 ? nameParts.sublist(1).join(' ') : ".";

      final response = await http.post(
        Uri.parse('${Helper.baseUrl}/v1/api/auth/register'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          "first_name": firstName,
          "last_name": lastName,
          "email": email,
          "password_hash": password,
          "role": "USER"
        }),
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 201 || data['success'] == true) {
        Get.snackbar('Success', 'Registration successful!');

        Get.to(() => LoginPage());
      } else {

        String error = data['message']?.toString() ?? 'Registration failed';

        Get.snackbar('Error', error);
      }
    } catch (e) {
      Get.snackbar('Error', 'Connection error: $e');
    } finally {
      isLoading.value = false;
    }
  }
}
