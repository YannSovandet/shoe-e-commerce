import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../Model/copong_model.dart';
import '../Model/product_model.dart';
import '../helper/helper.dart';
import 'histrory_controller.dart';

class CartController extends GetxController {
  var productCart = <Product>[].obs;
  var isLoading = false.obs;
  var appliedCoupon = Rxn<Coupon>(); // Nullable coupon
  var promoController = TextEditingController();

  double get subtotal {
    return productCart.fold(
      0.0,
      (sum, item) => sum + (item.price * item.quantity),
    );
  }

  double get shipping => productCart.isEmpty ? 0.0 : 1.70;

  double get totalCost => subtotal - totalDiscountAmount + shipping;

  String get firstItemDiscount {
    if (productCart.isNotEmpty) {
      return "${productCart[0].discountPercentage}%";
    }
    return "0%";
  }

  double get totalDiscountAmount {
    return productCart.fold(
      0.0,
      (sum, item) =>
          sum +
          ((item.price * item.quantity) * (item.discountPercentage / 100)),
    );
  }

  @override
  void onInit() {
    super.onInit();
    loadCartItems(); // Fetch when controller is created
  }

 Future<void> loadCartItems() async {
  final prefs = await SharedPreferences.getInstance();
  final String? token = prefs.getString('token');

  try {
    final response = await http.get(
      Uri.parse('${Helper.baseUrl}/v1/api/cart'),
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
    );

    if (response.statusCode == 200) {
      final responseData = jsonDecode(response.body);
      print("CART RESPONSE: ${response.body}");

      final data = responseData['data'];

      List<Product> fetchedProducts = [];

      /// ✅ LOOP CARTS
      if (data is List && data.isNotEmpty) {
        for (var cart in data) {
          List<dynamic> products = cart['productsInCart'] ?? [];

          for (var productJson in products) {
            /// ✅ productJson IS ALREADY THE PRODUCT
            Product product = Product.fromJson(productJson);

            /// ✅ GET quantity from cart_items_tb
            final cartItem = productJson['cart_items_tb'] ?? {};

            product.quantity = int.tryParse(
                  cartItem['quantity'].toString(),
                ) ??
                1;

            double totalPrice = double.tryParse(
                  cartItem['price_at_time'].toString(),
                ) ??
                0.0;

            product.price =
                product.quantity > 0 ? totalPrice / product.quantity : 0.0;

            fetchedProducts.add(product);
          }
        }
      }

      productCart.assignAll(fetchedProducts);
    }
  } catch (e) {
    print("Error loading cart ------: $e");
  }
}

Future<void> addProductToCart(Product product) async {
  final prefs = await SharedPreferences.getInstance();
  final token = prefs.getString('token');

  try {
    final response = await http.post(
      Uri.parse('${Helper.baseUrl}/v1/api/cart/add'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode({
        'product_id': product.id,
        'quantity': 1,
      }),
    );

    print("ADD CART RESPONSE: ${response.body}");

    if (response.statusCode == 200 || response.statusCode == 201) {
      await loadCartItems(); // sync
    } else {
      print("Add cart failed: ${response.body}");
    }
  } catch (e) {
    print("Error adding to cart: $e");
  }
}

// 2. Local UI update logic
// void addProductToLocalCart(Product product) {
//   int existingIndex =
//       productCart.indexWhere((item) => item.id == product.id);

//   if (existingIndex != -1) {
//     productCart[existingIndex].quantity++;
//     productCart.refresh();
//   } else {
//     product.quantity = 1;
//     productCart.add(product);
//   }
// }


  // Inside CartController
  Future<void> updateCartQty({
  required int productId,
  required int quantity,
}) async {
  final prefs = await SharedPreferences.getInstance();
  final token = prefs.getString('token');

  try {
    final response = await http.patch(
      Uri.parse('${Helper.baseUrl}/v1/api/cart'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode({
        'productId': productId,
        'quantity': quantity,
      }),
    );

    if (response.statusCode == 200) {
    } else {
      print('❌ Failed to update cart: ${response.body}');
    }
  } catch (e) {
    print('❌ Network error: $e');
  }
}
  Future<void> deleteCartItem(int productId) async {
  final prefs = await SharedPreferences.getInstance();
  final token = prefs.getString('token');

  try {
    final response = await http.delete(
      Uri.parse(
          '${Helper.baseUrl}/v1/api/cart/remove/$productId'),
      headers: {
        'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode == 200) {
      productCart.removeWhere((item) => item.id == productId);
      productCart.refresh();
    } else {
      print("Failed to delete: ${response.body}");
    }
  } catch (e) {
    print("Error deleting cart item: $e");
  }
}

  Future<void> applyPromoCode(String code) async {
    final prefs = await SharedPreferences.getInstance();
    final String? token = prefs.getString('token');
    try {
      final response = await http.get(
        Uri.parse('${Helper.baseUrl}/v1/api/coupon/$code'),
        headers: {
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['success']) {
          appliedCoupon.value = Coupon.fromJson(data['data']);
          Get.snackbar("Success", "Coupon Applied!");
        }
      } else {
        Get.snackbar("Error", "Invalid Promo Code");
      }
    } catch (e) {
      print("Promo error: $e");
    }
  }

  double get promoDiscountAmount {
    if (appliedCoupon.value == null) return 0.0;

    if (appliedCoupon.value!.discountType == "PERCENT") {
      return subtotal * (appliedCoupon.value!.discountValue)/100;
    } else {
      return appliedCoupon.value!.discountValue;
    }
  }

  double get totalCostAferPro {
    final total =
        subtotal - totalDiscountAmount - promoDiscountAmount + shipping;

    return total < 0 ? 0.0 : total;
  }



  var selectedMethod = "Cash".obs;

  void selectMethod(String value) {
    selectedMethod.value = value;
  }

  Future<void> checkout(String paymentMethod) async {
  final prefs = await SharedPreferences.getInstance();
  final token = prefs.getString('token');

  try {
    final response = await http.post(
      Uri.parse('${Helper.baseUrl}/v1/api/orders/checkout'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode({
        "items": productCart.map((product) {
          return {
            "product_id": product.id,
            "quantity": product.quantity,
          };
        }).toList(),
        "payment_method": paymentMethod,
      }),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      Get.snackbar("Success", "Checkout successful");

      // 1. Clear the cart locally
     // productCart.clear();

      // 2. REFRESH HISTORY DATA IMMEDIATELY
      // This tells HistoryController to fetch the new list from the server
      if (Get.isRegistered<HistoryController>()) {
        Get.find<HistoryController>().fetchOrders();
      }

      // 3. Optional: Navigate to home or history page
      // Get.offAll(() => HomePage()); 

    } else {
      Get.snackbar("Error", "Payment failed");
    }
  } catch (e) {
    print("Checkout error: $e");
    Get.snackbar("Error", "An unexpected error occurred");
  }
}


}