import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:shoes_store/pages/cart_page.dart';
import 'package:shoes_store/pages/detail_page.dart';

import '../controller/cart_controller.dart';
import '../controller/product_controller.dart';
import '../helper/helper.dart';

class SearchPageDetail extends StatelessWidget {
  final String searchQuery;
  const SearchPageDetail({super.key, required this.searchQuery});

  @override
  Widget build(BuildContext context) {
    final ProductController productController = Get.find<ProductController>();
    final CartController cartcontroller = Get.find<CartController>();
    var currentIndex = 0.obs;

    // Filter products based on search query
    final filteredProducts = productController.allProducts.where((product) {
      return product.title.toLowerCase().contains(searchQuery.toLowerCase());
    }).toList();
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leadingWidth: 65,
        backgroundColor: Color(0xfff8f9fb),
        automaticallyImplyLeading: false,
        title: Text("Found ${filteredProducts.length} products",
            style: TextStyle(fontSize: 20.sp)),
        leading: Padding(
          padding: const EdgeInsets.only(left: 20),
          child: Container(
              padding: EdgeInsets.only(right: 2),
              height: 40.h,
              width: 40.w,
              decoration: BoxDecoration(
                  shape: BoxShape.circle, color: Color(0xfffdfeff)),
              child: IconButton(
                  onPressed: () {
                    Get.back();
                  },
                  icon: Icon(
                    Icons.arrow_back_ios_new_sharp,
                    size: 18,
                  ))),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 15),
            child: Obx(
              () => IconButton(
                  onPressed: () => Get.to(CartPage()),
                  icon: Badge(
                      label:
                          Text(cartcontroller.productCart.length.toString()),
                      isLabelVisible: cartcontroller.productCart.isNotEmpty,
                      backgroundColor: const Color(0xffe91e63),
                      child:
                          const Icon(Icons.shopping_bag_outlined, size: 30))),
            ),
          )
        ],
      ),
      body: filteredProducts.isEmpty
          ? _buildEmptyState()
          : GridView.builder(
              padding: const EdgeInsets.all(15),
              itemCount: filteredProducts.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                childAspectRatio: 0.7,
              ),
              itemBuilder: (context, index) {
                final product = filteredProducts[index];
                // Use your existing product card design here
                return GestureDetector(
                  onTap: () {
                    Get.to(DetailPage(product: product));
                  },
                  child: Container(
                    padding: const EdgeInsets.all(7),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Column(
                      children: [
                        Expanded(
                            child: product.thumbnail.isNotEmpty
                                ? Image.network(
                                    product.thumbnail.startsWith('http')
                                        ? product.thumbnail
                                        : '${Helper.baseUrl}${product.thumbnail}',
                                    fit: BoxFit.cover,
                                    // This handles cases where the URL is valid but the image file is missing on the server
                                    errorBuilder:
                                        (context, error, stackTrace) =>
                                            Container(
                                      color: Colors.grey.shade200,
                                      child: const Icon(Icons.broken_image,
                                          color: Colors.grey),
                                    ),
                                  )
                                : Container(
                                    // This handles cases where the thumbnail string is empty
                                    color: Colors.grey.shade200,
                                    child: const Icon(Icons.image_outlined,
                                        color: Colors.grey),
                                  )),
                        const SizedBox(height: 8),
                        Container(
                          padding: EdgeInsets.only(
                              top: 10, right: 10, left: 10, bottom: 10),
                          decoration: BoxDecoration(
                              color: Color(0xffffffff),
                              borderRadius: BorderRadius.circular(15)),
                          height: 100.h,
                          width: double.infinity,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                product.title,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                    fontWeight: FontWeight.w600),
                              ),
                             Text(product.categoryname,style: TextStyle(color: Colors.black.withOpacity(0.5)),),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    '\$${product.price}',
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold),
                                  ),
                                  // GestureDetector(
                                  //   onTap: () {
                                  //     cartcontroller.addProductToCart(
                                  //       product,
                                  //     );
                                  //   },
                                  //   child: Container(
                                  //       decoration: BoxDecoration(
                                  //           color: Color(0xff5b9ee1),
                                  //           borderRadius:
                                  //               BorderRadius.circular(15)),
                                  //       height: 30.h,
                                  //       width: 30.w,
                                  //       child: Icon(
                                  //         Icons.add,
                                  //         color: Colors.white,
                                  //       )),
                                  // ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }

  Widget _buildEmptyState() {
    return const Center(child: Text("No products found."));
  }
}
