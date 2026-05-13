import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;


import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shoes_store/helper/helper.dart';

import '../Model/product_model.dart';
import '../service/api_service.dart';
import 'auth_contoller.dart';

class ProductController extends GetxController {
  final CarouselSliderController carouselController = CarouselSliderController();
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
    // Filter based on the brandId we extracted in the model
    var results = allProducts.where((product) {
      return product.brandId == selectedId;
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

  Future< void >fetchProducts() async {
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
    final prefs = await SharedPreferences.getInstance();
    final String? token = prefs.getString('token');

    final response = await http.get(
      Uri.parse('${Helper.baseUrl}/v1/api/favorite/me'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode == 200) {
      final decodedBody = jsonDecode(response.body);
      // Access path: data (Map) -> favoriteProducts (List)
      final List<dynamic>? favList = decodedBody['data']['favoriteProducts'];

      if (favList != null) {
        favoriteProducts.assignAll(
          favList.map((item) => Product.fromJson(item)).toList()
        );
      }
    } else if (response.statusCode == 401) {
      // Use AuthController to refresh token if it expired
      await Get.find<AuthController>().handleRefreshToken();
      loadFavorite(); // Retry
    }
  }

void toggleFavorite(Product product) async {
  final prefs = await SharedPreferences.getInstance();
  final String? token = prefs.getString('token');

  // 1. Identify the current state
  bool isAlreadyFav = favoriteProducts.any((p) => p.id == product.id);
  
  // 2. Optimistic UI Update
  if (isAlreadyFav) {
    favoriteProducts.removeWhere((p) => p.id == product.id);
  } else {
    favoriteProducts.add(product);
  }

  try {
    http.Response response;

    if (isAlreadyFav) {
      // DELETE request to remove: {{baseURL}}/v1/api/favorite/3
      response = await http.delete(
        Uri.parse('${Helper.baseUrl}/v1/api/favorite/${product.id}'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
    } else {
      // POST request to add: {{baseURL}}/v1/api/favorite/
      response = await http.post(
        Uri.parse('${Helper.baseUrl}/v1/api/favorite/'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({'product_id': product.id}), 
      );
    }

    if (response.statusCode != 200 && response.statusCode != 201) {
      // Revert if server fails
      if (isAlreadyFav) {
        favoriteProducts.add(product);
      } else {
        favoriteProducts.removeWhere((p) => p.id == product.id);
      }
      Get.snackbar("Sync Error", "Status: ${response.statusCode}");
      print("=======${response.body}");
    }
  } catch (e) {
    print("Connection Error: $e");
  }
}

}
