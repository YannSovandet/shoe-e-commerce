import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../Model/CartItem_model.dart';
import '../Model/copong_model.dart';
import '../helper/helper.dart';
import 'histrory_controller.dart';

class CartController extends GetxController {
  var productCart = <CartItem>[].obs;
  var isLoading = false.obs;

  // Backend Summary Observables
  var subtotalSummary = 0.0.obs;
  var discountAmountSummary = 0.0.obs;
  var shippingSummary = 0.0.obs;
  var totalSummary = 0.0.obs;

  // Coupon / Voucher Observables
  var appliedCoupon = Rxn<Coupon>();
  var isApplyingPromo = false.obs;
  var promoController = TextEditingController();

  // Payment Selection
  var selectedMethod = "cash".obs;

  void selectMethod(String value) {
    selectedMethod.value = value;
  }

  // Getters for UI display
  double get subtotal => subtotalSummary.value;
  double get shipping => shippingSummary.value;
  double get totalDiscountAmount => discountAmountSummary.value;

  String get discountPercentageLabel {
    if (productCart.isNotEmpty) {
      return productCart[0].discountPercent.toStringAsFixed(0);
    }
    return "0%";
  }

  double get promoDiscountAmount {
    if (appliedCoupon.value == null) return 0.0;
    if (appliedCoupon.value!.discountType.toUpperCase() == "PERCENT") {
      return (subtotalSummary.value * appliedCoupon.value!.discountValue) / 100;
    } else {
      return appliedCoupon.value!.discountValue;
    }
  }

  // Final Total = (Subtotal - Item Discounts) - Promo Discount + Shipping
  double get totalCostAferPro {
    final netTotal = (subtotalSummary.value - discountAmountSummary.value) -
        promoDiscountAmount +
        shippingSummary.value;
    return netTotal < 0 ? 0.0 : netTotal;
  }

  @override
  void onInit() {
    super.onInit();
    loadCartItems();
  }

  @override
  void onClose() {
    promoController.dispose();
    super.onClose();
  }

  Future<void> loadCartItems() async {
    final prefs = await SharedPreferences.getInstance();
    final String? token = prefs.getString('token');
    isLoading.value = true;

    try {
      final response = await http.get(
        Uri.parse('${Helper.baseUrl}/api/cart'),
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final List<dynamic> itemsJson = data['items'] ?? [];
        productCart.value =
            itemsJson.map((e) => CartItem.fromJson(e)).toList();

        if (data['summary'] != null) {
          subtotalSummary.value =
              double.tryParse(data['summary']['subtotal'].toString()) ?? 0.0;
          discountAmountSummary.value =
              double.tryParse(data['summary']['discount_amount'].toString()) ?? 0.0;
          shippingSummary.value =
              double.tryParse(data['summary']['shipping'].toString()) ?? 0.0;
          totalSummary.value =
              double.tryParse(data['summary']['total'].toString()) ?? 0.0;
        }
      } else {
        debugPrint("Failed to load cart: ${response.statusCode}");
      }
    } catch (e) {
      debugPrint("Error loading cart: $e");
    } finally {
      isLoading.value = false;
    }
  }

  Future<String?> addProductToCart({
    required int productSizeId,
    int quantity = 1,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');
    if (token == null) return 'You need to be logged in.';

    try {
      final response = await http.post(
        Uri.parse('${Helper.baseUrl}/api/cart'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({
          'product_size_id': productSizeId,
          'quantity': quantity,
        }),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        await loadCartItems();
        return null;
      }

      final decoded = jsonDecode(response.body);
      return decoded['message'] ?? 'Unable to add item.';
    } catch (e) {
      return 'Network error. Please try again.';
    }
  }

  Future<void> updateCartQty({
    required int cartItemId,
    required int quantity,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');

    try {
      final response = await http.put(
        Uri.parse('${Helper.baseUrl}/api/cart/$cartItemId'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({'quantity': quantity}),
      );

      if (response.statusCode == 200) {
        await loadCartItems();
      } else {
        final decoded = jsonDecode(response.body);
        Get.snackbar(
          "Notice",
          decoded['message'] ?? "Could not update quantity",
          snackPosition: SnackPosition.BOTTOM,
        );
        await loadCartItems();
      }
    } catch (e) {
      debugPrint('Error updating quantity: $e');
    }
  }

  Future<void> deleteCartItem(int cartItemId) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');

    try {
      final response = await http.delete(
        Uri.parse('${Helper.baseUrl}/api/cart/$cartItemId'),
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        productCart.removeWhere((item) => item.id == cartItemId);
        await loadCartItems();
      }
    } catch (e) {
      debugPrint("Error deleting cart item: $e");
    }
  }

  Future<bool> applyPromoCode(String code) async {
    final trimmed = code.trim();
    if (trimmed.isEmpty) {
      Get.snackbar("Notice", "Please enter a promo code");
      return false;
    }

    isApplyingPromo.value = true;
    final prefs = await SharedPreferences.getInstance();
    final String? token = prefs.getString('token');

    try {
      final response = await http.get(
        Uri.parse('${Helper.baseUrl}/api/coupon/$trimmed'),
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['success'] == true || data['data'] != null) {
          appliedCoupon.value = Coupon.fromJson(data['data'] ?? data);
          Get.snackbar("Success", "Coupon Applied!");
          return true;
        }
      }

      final errorData = jsonDecode(response.body);
      Get.snackbar("Error", errorData['message'] ?? "Invalid Promo Code");
      return false;
    } catch (e) {
      Get.snackbar("Error", "Could not apply coupon");
      return false;
    } finally {
      isApplyingPromo.value = false;
    }
  }

  void removeCoupon() {
    appliedCoupon.value = null;
    promoController.clear();
    Get.snackbar("Notice", "Promo code removed");
  }

  Future<void> checkout(String paymentMethod) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');

    try {
      final response = await http.post(
        Uri.parse('${Helper.baseUrl}/api/orders/checkout'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({
          "items": productCart.map((item) => {
            "product_id": item.productId,
            "product_size_id": item.productSizeId,
            "quantity": item.quantity,
          }).toList(),
          "payment_method": paymentMethod,
          "coupon_code": appliedCoupon.value?.code,
        }),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        Get.snackbar("Success", "Checkout successful");
        productCart.clear();
        appliedCoupon.value = null;
        promoController.clear();

        if (Get.isRegistered<HistoryController>()) {
          Get.find<HistoryController>().fetchOrders();
        }
      } else {
        Get.snackbar("Error", "Payment failed");
      }
    } catch (e) {
      Get.snackbar("Error", "An unexpected error occurred");
    }
  }
}