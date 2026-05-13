import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:shoes_store/Model/product_model.dart';
import 'package:shoes_store/controller/cart_controller.dart';
import 'package:shoes_store/controller/product_controller.dart';
import 'package:shoes_store/helper/helper.dart';
import 'package:shoes_store/pages/cart_page.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class DetailPage extends StatelessWidget {
  final Product product;
  PageController pageController = PageController();
  final ProductController productcontroller = Get.find<ProductController>();
  final CartController cartcontroller = Get.put(CartController());

  var isselected = false.obs;
  var currentIndex = 0.obs;
  var selectedSize = 0.obs;

  var _isManualSelection = false.obs;
  DetailPage({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Color(0xffffffff),
      appBar: AppBar(
        leadingWidth: 65,
        backgroundColor: Color(0xfff8f9fb),
        automaticallyImplyLeading: false,
        title: Text("Men's Shoes"),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 15),
            child: Obx(() {
              bool isFav = productcontroller.favoriteProducts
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
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: 230.h,
              width: size.width,
              color: Color(0xfff8f9fb),
              child: Padding(
                padding: const EdgeInsets.only(
                    top: 10, left: 15, right: 15, bottom: 10),
                child: Column(
                  children: [
                    Stack(
                      children: [
                        Container(
                          padding: EdgeInsets.only(bottom: 30),
                          height: 200.h,
                          width: size.width,
                          decoration: BoxDecoration(
                              color: Colors.grey[300],
                              borderRadius: BorderRadius.circular(20)),
                          child: PageView.builder(
                            controller: pageController,
                            itemCount: product.images.length,
                            onPageChanged: (index) {
                              if (!_isManualSelection.value) {
                                currentIndex.value = index;
                              }
                              // This updates the gallery selection when you swipe the big image
                              currentIndex.value = index;
                            },
                            itemBuilder: (context, index) {
                              return product.images.isNotEmpty
                                  ? Image.network(
                                      product.images[index].startsWith('http')
                                          ? product.images[index]
                                          : '${Helper.baseUrl}${product.images[index]}',
                                      fit: BoxFit.scaleDown,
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
                                    );
                            },
                          ),
                        ),
                        Positioned(
                          bottom: 20.h,
                          left: 0,
                          right: 0, // Centering trick
                          child: Center(
                            child: SmoothPageIndicator(
                              controller: pageController,
                              count: product.images.isEmpty
                                  ? 1
                                  : product.images.length,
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
            Container(
              width: size.width,
              decoration: BoxDecoration(
                  color: Color(0xffffffff),
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(30),
                      topRight: Radius.circular(30))),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  spacing: 10,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.title,
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
                    ),
                    Text(
                      "\$${product.price}",
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
                    ),
                    Text(
                      product.description,
                      style: TextStyle(
                          fontSize: 16, color: Colors.black.withOpacity(0.5)),
                    ),
                    Text(
                      "Gallerry",
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                    ),
                    Row(
                      children: List.generate(
                        product.images.length,
                        (index) {
                          return Padding(
                            padding: const EdgeInsets.all(5),
                            child: GestureDetector(
                              onTap: () {
                                currentIndex.value = index;
                                isselected.value != isselected.value;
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
                                              : Colors.transparent),
                                    ),
                                    child: Center(
                                      child: product.images.isNotEmpty
                                          ? Image.network(
                                              product.images[index]
                                                      .startsWith('http')
                                                  ? product.images[index]
                                                  : '${Helper.baseUrl}${product.images[index]}',
                                              fit: BoxFit.cover,
                                              // This handles cases where the URL is valid but the image file is missing on the server
                                              errorBuilder: (context, error,
                                                      stackTrace) =>
                                                  Container(
                                                color: Colors.grey.shade200,
                                                child: const Icon(
                                                    Icons.broken_image,
                                                    color: Colors.grey),
                                              ),
                                            )
                                          : Container(
                                              // This handles cases where the thumbnail string is empty
                                              color: Colors.grey.shade200,
                                              child: const Icon(
                                                  Icons.image_outlined,
                                                  color: Colors.grey),
                                            ),
                                    ),
                                  )),
                            ),
                          );
                        },
                      ),
                    ),
                    Text(
                      "Size",
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                    ),
                    Row(
                      children: List.generate(product.sizes.length, (index) {
                        return Obx(
                          () => GestureDetector(
                              onTap: () =>
                                  productcontroller.selectedSize.value = index,
                              child: Container(
                                margin: EdgeInsets.only(right: 10),
                                height: 45.h,
                                width: 45.w,
                                decoration: BoxDecoration(
                                    color:
                                        productcontroller.selectedSize.value ==
                                                index
                                            ? Color(0xff599fe3)
                                            : Colors.grey[100],
                                    border: Border.all(
                                        width: 1.5,
                                        color: productcontroller
                                                    .selectedSize.value ==
                                                index
                                            ? Colors.blue
                                            : Colors.transparent),
                                    borderRadius: BorderRadius.circular(10)),
                                child: Center(
                                  child: Text(
                                    product.sizes[index],
                                    style: TextStyle(
                                        fontSize: 17,
                                        color: productcontroller
                                                    .selectedSize.value ==
                                                index
                                            ? Colors.white
                                            : Colors.black),
                                  ),
                                ),
                              )),
                        );
                      }),
                    ),
                    SizedBox(
                      height: 3,
                    ),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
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
        height: 100.h, // Adjusted height
        child: Row(
          children: [
            Obx(() {
              // 1. Check if the product is in the cart
              var cartItem = cartcontroller.productCart
                  .firstWhereOrNull((p) => p.id == product.id);
              bool isInCart = cartItem != null;
              int quantity = cartItem?.quantity ?? 0;
              return Expanded(
                child: GestureDetector(
                  onTap: () {
                    if (isInCart) {
                      Get.to(() => CartPage());
                    } else {
                      cartcontroller.addProductToCart(
                        product
                      );
                     
                    }
                  },
                  child: AnimatedContainer(
                    duration:
                        const Duration(milliseconds: 300), // Smooth transition
                    padding: EdgeInsets.symmetric(horizontal: 15.w),
                    height: 50.h,
                    decoration: BoxDecoration(
                      color: const Color(0xff599fe3),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    // 2. Logic to switch content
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
                              // Quantity Badge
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

                              // Text
                              Padding(
                                padding: EdgeInsets.only(left: 25.w),
                                child: Text(
                                  "View your cart",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 15.sp,
                                  ),
                                ),
                              ),

                              // Price
                              Text(
                                "\$${cartItem.price}",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15.sp,
                                ),
                              )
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
