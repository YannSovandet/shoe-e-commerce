import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;

import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shoes_store/helper/helper.dart';

import '../Model/product_model.dart';
import '../service/api_client.dart';
import '../service/api_service.dart';
import 'auth_contoller.dart';

class ProductController extends GetxController {
  final CarouselSliderController carouselController =
      CarouselSliderController();
  var isLoading = true.obs;
  var products = <Product>[].obs;
  var productCart = <Product>[].obs;
  var favoriteProducts = <Product>[].obs;
  var currentIndex = 0.obs;
  var searchHistory = <String>[].obs;
  var pageIndex = 0.obs;
  var activePageIndex = 0.obs;
  var selectedSize = 0.obs;
  var selectedColor = 0.obs;

  var allProducts = <Product>[].obs;
  var filteredProducts = <Product>[].obs;

  var selectedCategoryIndex = 0.obs;

  final mypage = [
    Image.asset('assets/images/banner/Frame 416.png'),
    Image.asset('assets/images/banner/Frame 417.png'),
    Image.asset('assets/images/banner/Frame 418.png'),
  ];

  @override
  void onInit() {
    _checkInitialData();
    super.onInit();
  }

  final List<Map<String, dynamic>> brands = [
    {"id": 0, "name": "All"}, // Special case for "All"
    {"id": 1, "name": "Nike"},
    {"id": 2, "name": "Adidas"},
    {"id": 3, "name": "Van"},
    {"id": 4, "name": "Converse"},
    {"id": 5, "name": "Puma"},
  ];

  Future<void> _checkInitialData() async {
    final prefs = await SharedPreferences.getInstance();
    if (prefs.getString('token') != null) {
      fetchProducts();
      loadFavorite();
    }
  }

  void changeBrand(int index) {
    selectedCategoryIndex.value = index;
    int selectedId = brands[index]['id'];

    if (selectedId == 0) {
      // Show everything
      filteredProducts.assignAll(allProducts);
    } else {
      // Filter based on categoryId (the API has categories, not brands)
      var results = allProducts.where((product) {
        return product.categoryId == selectedId;
      }).toList();

      filteredProducts.assignAll(results);
    }
  }

  void addSearchQuery(String query) {
    String formattedQuery = query.trim();
    if (formattedQuery.isEmpty) return;

    // If it already exists, remove it first so we can move it to the top
    if (searchHistory.contains(formattedQuery)) {
      searchHistory.remove(formattedQuery);
    }
    // Insert at the beginning (index 0)
    searchHistory.insert(0, formattedQuery);
  }

  void changeTabIndex(int index) {
    currentIndex.value = index;
  }

  Future<void> fetchProducts() async {
    try {
      isLoading(true);
      var fetchedList = await ApiService.fetchProducts();

      allProducts.assignAll(fetchedList);
      filteredProducts.assignAll(fetchedList);
    } finally {
      isLoading(false);
    }
  }

 Future<void> loadFavorite() async {
  try {
    final prefs = await SharedPreferences.getInstance();
    final int? userId = prefs.getInt('user_id');

    if (userId == null) {
      debugPrint('loadFavorite: no user_id found in prefs');
      return;
    }

    final response = await ApiClient.get(
      '${Helper.baseUrl}/api/product/$userId/favorites',
    );

    if (response == null) {
      Get.snackbar('Error', 'Session expired, please log in again');
      return;
    }

    if (response.statusCode == 200) {
      Map<String, dynamic> decoded = {};
      try {
        decoded = jsonDecode(response.body);
      } catch (_) {
        debugPrint('loadFavorite: invalid JSON response');
        return;
      }

      final List<dynamic>? favList =
          decoded['user']?['favorites']?['data'];

      if (favList != null) {
        favoriteProducts.assignAll(
          favList.map((item) => Product.fromJson(item)).toList(),
        );
      }
    } else {
      debugPrint(
          'loadFavorite failed: ${response.statusCode} ${response.body}');
    }
  } catch (e) {
    debugPrint('loadFavorite exception: $e');
  }
}

 void toggleFavorite(Product product) async {
  bool isAlreadyFav = favoriteProducts.any((p) => p.id == product.id);

  // Optimistic UI update
  if (isAlreadyFav) {
    favoriteProducts.removeWhere((p) => p.id == product.id);
  } else {
    favoriteProducts.add(product);
  }

  try {
    // Same POST endpoint toggles the state server-side —
    // no separate DELETE route exists.
    final response = await ApiClient.post(
      '${Helper.baseUrl}/api/products/${product.id}/favorite',
      {'product_id': product.id},
    );

    if (response == null) {
      _revertFavorite(isAlreadyFav, product);
      Get.snackbar('Error', 'Session expired, please log in again');
      return;
    }

    if (response.statusCode == 200 || response.statusCode == 201) {
      // Optionally trust the server's returned state over our own guess
      Map<String, dynamic> decoded = {};
      try {
        decoded = jsonDecode(response.body);
      } catch (_) {}

      final bool? serverIsFavorite = decoded['is_favorite'];
      if (serverIsFavorite != null) {
        final currentlyInList = favoriteProducts.any((p) => p.id == product.id);
        if (serverIsFavorite && !currentlyInList) {
          favoriteProducts.add(product);
        } else if (!serverIsFavorite && currentlyInList) {
          favoriteProducts.removeWhere((p) => p.id == product.id);
        }
      }
    } else {
      _revertFavorite(isAlreadyFav, product);
      Get.snackbar('Sync Error', 'Status: ${response.statusCode}');
      debugPrint('toggleFavorite error body: ${response.body}');
    }
  } catch (e) {
    _revertFavorite(isAlreadyFav, product);
    Get.snackbar('Error', 'Connection error');
    debugPrint('toggleFavorite exception: $e');
  }
}

void _revertFavorite(bool wasAlreadyFav, Product product) {
  if (wasAlreadyFav) {
    favoriteProducts.add(product);
  } else {
    favoriteProducts.removeWhere((p) => p.id == product.id);
  }
}
}
