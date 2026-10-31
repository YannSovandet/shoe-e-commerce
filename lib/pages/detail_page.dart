import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:shoes_store/Model/product_model.dart';
import 'package:shoes_store/controller/cart_controller.dart';
import 'package:shoes_store/controller/product_controller.dart';
import 'package:shoes_store/pages/cart_page.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../Model/CartItem_model.dart';

class DetailPage extends StatefulWidget {
  final Product product;
  const DetailPage({super.key, required this.product});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  final PageController pageController = PageController();
  final ProductController productcontroller = Get.find<ProductController>();
  late final CartController cartcontroller;

  final RxInt currentIndex = 0.obs;

  Product get product => widget.product;

  @override
  void initState() {
    super.initState();
    // Safely retrieve or instantiate CartController
    cartcontroller = Get.isRegistered<CartController>()
        ? Get.find<CartController>()
        : Get.put(CartController());

    // Reset selected size when opening a new product
    productcontroller.selectedSize.value = -1;
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: const Color(0xffffffff),
      appBar: AppBar(
        leadingWidth: 65,
        backgroundColor: const Color(0xfff8f9fb),
        automaticallyImplyLeading: false,
        title: const Text("Men's Shoes"),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 15),
            child: Obx(() {
              final bool isFav = productcontroller.favoriteProducts
                  .any((p) => p.id == product.id);
              return IconButton(
                onPressed: () => productcontroller.toggleFavorite(product),
                icon: Icon(
                  isFav ? Icons.favorite : Icons.favorite_border,
                  color: isFav ? Colors.redAccent : Colors.black,
                  size: 25,
                ),
              );
            }),
          )
        ],
        leading: Padding(
          padding: const EdgeInsets.only(left: 20),
          child: Container(
            padding: const EdgeInsets.only(right: 2),
            height: 40.h,
            width: 40.w,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Color(0xfffdfeff),
            ),
            child: IconButton(
              onPressed: () => Get.back(),
              icon: const Icon(Icons.arrow_back_ios_new_sharp, size: 18),
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Image Carousel Section
            Container(
              height: 230.h,
              width: size.width,
              color: const Color(0xfff8f9fb),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                child: Column(
                  children: [
                    Stack(
                      children: [
                        Container(
                          padding: const EdgeInsets.only(bottom: 30),
                          height: 200.h,
                          width: size.width,
                          decoration: BoxDecoration(
                            color: Colors.grey[300],
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: PageView.builder(
                            controller: pageController,
                            itemCount: product.images.length,
                            onPageChanged: (index) => currentIndex.value = index,
                            itemBuilder: (context, index) {
                              return product.images.isNotEmpty
                                  ? Image.network(
                                      product.images[index],
                                      fit: BoxFit.scaleDown,
                                      errorBuilder: (context, error, stackTrace) =>
                                          Container(
                                        color: Colors.grey.shade200,
                                        child: const Icon(Icons.broken_image,
                                            color: Colors.grey),
                                      ),
                                    )
                                  : Container(
                                      color: Colors.grey.shade200,
                                      child: const Icon(Icons.image_outlined,
                                          color: Colors.grey),
                                    );
                            },
                          ),
                        ),
                        Positioned(
                          bottom: 20.h,
                          left: 0,
                          right: 0,
                          child: Center(
                            child: SmoothPageIndicator(
                              controller: pageController,
                              count: product.images.isEmpty ? 1 : product.images.length,
                              effect: const WormEffect(
                                dotHeight: 10,
                                dotWidth: 10,
                                activeDotColor: Colors.blueAccent,
                                dotColor: Colors.grey,
                              ),
                            ),
                          ),
                        )
                      ],
                    )
                  ],
                ),
              ),
            ),

            // Product Information Section
            Container(
              width: size.width,
              decoration: const BoxDecoration(
                color: Color(0xffffffff),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.title,
                      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 8),

                    // Price display
                    product.discountPrice != null &&
                            product.discountPrice! < product.price
                        ? Row(
                            children: [
                              Text(
                                "\$${product.discountPrice!.toStringAsFixed(2)}",
                                style: const TextStyle(
                                    fontSize: 20, fontWeight: FontWeight.w700),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                "\$${product.price.toStringAsFixed(2)}",
                                style: const TextStyle(
                                  fontSize: 15,
                                  color: Colors.grey,
                                  decoration: TextDecoration.lineThrough,
                                ),
                              ),
                            ],
                          )
                        : Text(
                            "\$${product.price.toStringAsFixed(2)}",
                            style: const TextStyle(
                                fontSize: 20, fontWeight: FontWeight.w700),
                          ),
                    const SizedBox(height: 8),

                    Text(
                      product.description,
                      style: TextStyle(
                          fontSize: 16, color: Colors.black.withOpacity(0.5)),
                    ),
                    const SizedBox(height: 14),

                    // Gallery thumbnails
                    const Text(
                      "Gallery",
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: List.generate(product.images.length, (index) {
                        return Padding(
                          padding: const EdgeInsets.only(right: 10),
                          child: GestureDetector(
                            onTap: () {
                              currentIndex.value = index;
                              pageController.animateToPage(
                                index,
                                duration: const Duration(milliseconds: 300),
                                curve: Curves.easeInOut,
                              );
                            },
                            child: Obx(() => AnimatedContainer(
                                  duration: const Duration(milliseconds: 200),
                                  height: 55.h,
                                  width: 55.w,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    color: currentIndex.value == index
                                        ? Colors.grey.shade400
                                        : Colors.grey[100],
                                    border: Border.all(
                                      width: 1.5,
                                      color: currentIndex.value == index
                                          ? Colors.blue
                                          : Colors.transparent,
                                    ),
                                  ),
                                  child: Center(
                                    child: product.images.isNotEmpty
                                        ? Image.network(
                                            product.images[index],
                                            fit: BoxFit.cover,
                                            errorBuilder: (context, error, stackTrace) =>
                                                Container(
                                              color: Colors.grey.shade200,
                                              child: const Icon(Icons.broken_image,
                                                  color: Colors.grey),
                                            ),
                                          )
                                        : Container(
                                            color: Colors.grey.shade200,
                                            child: const Icon(Icons.image_outlined,
                                                color: Colors.grey),
                                          ),
                                  ),
                                )),
                          ),
                        );
                      }),
                    ),
                    const SizedBox(height: 14),

                    // Size Selection
                    const Text(
                      "Size",
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: List.generate(product.sizes.length, (index) {
                        return Obx(() {
                          final bool isSelected =
                              productcontroller.selectedSize.value == index;
                          return GestureDetector(
                            onTap: () => productcontroller.selectedSize.value = index,
                            child: Container(
                              margin: const EdgeInsets.only(right: 10),
                              height: 45.h,
                              width: 45.w,
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? const Color(0xff599fe3)
                                    : Colors.grey[100],
                                border: Border.all(
                                  width: 1.5,
                                  color: isSelected
                                      ? Colors.blue
                                      : Colors.transparent,
                                ),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Center(
                                child: Text(
                                  product.sizes[index].label,
                                  style: TextStyle(
                                    fontSize: 17,
                                    color: isSelected ? Colors.white : Colors.black,
                                  ),
                                ),
                              ),
                            ),
                          );
                        });
                      }),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            )
          ],
        ),
      ),

      // Bottom Bar (Add to Cart / View Cart)
      bottomNavigationBar: Container(
        padding: EdgeInsets.only(left: 20, right: 20, bottom: 30.h, top: 10.h),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        height: 100.h,
        child: Row(
          children: [
            Obx(() {
              final int sizeIndex = productcontroller.selectedSize.value;
              final int? selectedSizeId =
                  sizeIndex != -1 ? product.sizes[sizeIndex].id : null;

              // Match by product ID and specific size ID
              final CartItem? cartItem = selectedSizeId == null
                  ? null
                  : cartcontroller.productCart.firstWhereOrNull(
                      (item) =>
                          item.productId == product.id &&
                          item.productSizeId == selectedSizeId,
                    );

              final bool isInCart = cartItem != null;
              final int quantity = cartItem?.quantity ?? 0;

              return Expanded(
                child: GestureDetector(
                  onTap: () async {
                    if (isInCart) {
                      Get.to(() => CartPage());
                    } else {
                      if (selectedSizeId == null) {
                        Get.snackbar('Select a size', 'Please choose a size first');
                        return;
                      }

                      final String? error = await cartcontroller.addProductToCart(
                        productSizeId: selectedSizeId,
                        quantity: 1,
                      );

                      if (error != null) {
                        Get.snackbar('Could not add to cart', error);
                      }
                    }
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    padding: EdgeInsets.symmetric(horizontal: 15.w),
                    height: 50.h,
                    decoration: BoxDecoration(
                      color: const Color(0xff599fe3),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: !isInCart
                        ? Center(
                            child: Text(
                              "Add to cart",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 15.sp,
                              ),
                            ),
                          )
                        : Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                height: 27.h,
                                width: 27.w,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                      width: 1.5, color: Colors.white),
                                ),
                                child: Center(
                                  child: Text(
                                    quantity.toString(),
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 13.sp,
                                    ),
                                  ),
                                ),
                              ),
                              Text(
                                "View your cart",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15.sp,
                                ),
                              ),
                              Text(
                                "\$${(cartItem.discountPrice ?? cartItem.price).toStringAsFixed(2)}",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15.sp,
                                ),
                              ),
                            ],
                          ),
                  ),
                ),
              );
            })
          ],
        ),
      ),
    );
  }
}