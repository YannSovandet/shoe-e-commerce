import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:shoes_store/controller/cart_controller.dart';

import '../controller/product_controller.dart';
import '../helper/helper.dart';
import '../pages/cart_page.dart';
import '../pages/detail_page.dart';

class CustomHomepageWidget extends StatelessWidget {
   CustomHomepageWidget({super.key});

 final CartController cartcontroller = Get.put(CartController());
 final ProductController controller = Get.put(ProductController());
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: Row(
            children: [
              Image.asset(
                'assets/images/logos/Logo-for-flutter-app (3).png',
                height: 40.h,
              ),
            ],
          ),
          backgroundColor: Colors.white,
          elevation: 0,
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 15),
              child: Obx(
                () => IconButton(
                    onPressed: () => Get.to(CartPage()),
                    icon: Badge(
                        label: Text(cartcontroller.productCart.length.toString()),
                        isLabelVisible: cartcontroller.productCart.isNotEmpty,
                        backgroundColor: const Color(0xffe91e63),
                        child:
                            const Icon(Icons.shopping_bag_outlined, size: 30))),
              ),
            )
          ],
          automaticallyImplyLeading: false,
        ),
        body: SingleChildScrollView(
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.only(left: 15,right: 15,top: 5),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CarouselSlider(
                    carouselController: controller.carouselController,
                      items: controller.mypage,
                      options: CarouselOptions(
                        height: 165.h,
                        autoPlay: true,
                        autoPlayCurve: Curves.fastOutSlowIn,
                        viewportFraction: 1,
                        enlargeCenterPage: true,
                        autoPlayAnimationDuration:
                            Duration(milliseconds: 500),
                        onPageChanged: (index, reason) {
                          controller.pageIndex.value = index;
                          controller.activePageIndex.value = index;
                        },
                      )),
                     SizedBox(height: 10.h,),
                  Obx(() => Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List<Widget>.generate(
                        controller.mypage.length,
                        (index) => Padding(
                          padding:
                              const EdgeInsets.symmetric(horizontal: 5),
                          child: GestureDetector(
                            onTap: () {
                              controller.carouselController.animateToPage(index);
                            },
                            child: CircleAvatar(
                                radius: 5,
                                backgroundColor:
                                    controller.activePageIndex.value == index
                                        ? Colors.blueAccent
                                        : Colors.grey.shade500),
                          ),
                        ),
                      ))),
                //  SizedBox(height: 5,),
                  // Categories Section
                  Text("Categories",
                      style: TextStyle(
                          fontSize: 16.h, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 10),
                  Obx(() => SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                            children: List.generate(controller.brands.length, (index) {
                          bool isSelected =
                              controller.selectedCategoryIndex.value == index;
                          return GestureDetector(
                            onTap: () => controller.changeBrand(index),
                            child: Container(
                              margin: const EdgeInsets.only(right: 10),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 15, vertical: 8),
                              decoration: BoxDecoration(
                                  color: isSelected
                                      ? const Color(0xffa3cef1)
                                      : Colors.transparent,
                                  border: Border.all(
                                      color: Colors.grey.withOpacity(0.5)),
                                  borderRadius: BorderRadius.circular(10)),
                              child: Text(
                                controller.brands[index]['name'].toString(),
                                style: TextStyle(
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w700),
                              ),
                            ),
                          );
                        })),
                      )),
                  const SizedBox(height: 20),

                  // Products Grid
                  Obx(() {
                    if (controller.isLoading.value) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    return GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: controller.filteredProducts.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 15,
                        mainAxisSpacing: 15,
                        childAspectRatio: 0.7,
                      ),
                      itemBuilder: (context, index) {
                        final product = controller.filteredProducts[index];
                        return Stack(
                          children: [
                            GestureDetector(
                              onTap: () => Get.to(DetailPage(product: product)),
                              child: Container(
                                padding: const EdgeInsets.all(7),
                                decoration: BoxDecoration(
                                  color: Colors.grey.shade200,
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                child: Column(
                                  children: [
                                    Expanded(
                                      child: Container(
                                        height: 200.h,
                                        width: 200.w,
                                        child: product.thumbnail.isNotEmpty
                                                // ? Image.network(
                                                //     product.thumbnail
                                                //             .startsWith('http')
                                                //         ? product.thumbnail
                                                //         :'${Helper.baseUrl}${product.thumbnail}',
                                                 ? Image.network(
                                                    product.thumbnail
                                                            .startsWith('http')
                                                        ? product.thumbnail
                                                        :'${Helper.baseUrl}${product.thumbnail}',
                                                    fit: BoxFit.cover,
                                                    // This handles cases where the URL is valid but the image file is missing on the server
                                                    errorBuilder: (context,
                                                            error,
                                                            stackTrace) =>
                                                        Container(
                                                      color:
                                                          Colors.grey.shade200,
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
                                    ),
                                    const SizedBox(height: 8),
                                    Container(
                                      padding: const EdgeInsets.all(10),
                                      decoration: BoxDecoration(
                                          color: Colors.white60,
                                          borderRadius:
                                              BorderRadius.circular(15)),
                                     // height: 95.h,
                                      width: double.infinity,
                                      child: Column(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            product.title,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: const TextStyle(
                                                fontWeight: FontWeight.w700),
                                          ),
                                          SizedBox(height: 3,),
                                          Text(product.categoryname,style: TextStyle(color: Colors.black.withOpacity(0.5)),),
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text('\$${product.price}',
                                                  style: const TextStyle(
                                                      fontWeight:
                                                          FontWeight.bold)),
                                              GestureDetector(
                                                onTap: () => 
                                                Get.to(DetailPage(product: product)),
                                               //  cartcontroller.addProductToCart(product),
                                                child: Container(
                                                    decoration: BoxDecoration(
                                                        color: const Color(
                                                            0xff5b9ee1),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(15)),
                                                    height: 30.h,
                                                    width: 30.w,
                                                    child: const Icon(Icons.add,
                                                        color: Colors.white)),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            // Individual Favorite Heart Logic
                            Positioned(
                              top: -1,
                              right: -3,
                              child: Obx(() {
                                bool isFav = controller.favoriteProducts
                                    .any((p) => p.id == product.id);
                                return IconButton(
                                  padding: EdgeInsets.zero,
                                  onPressed: () =>
                                      controller.toggleFavorite(product),
                                  icon: Icon(
                                    isFav
                                        ? Icons.favorite
                                        : Icons.favorite_border,
                                    color:
                                        isFav ? Colors.redAccent.shade200 : Colors.black.withOpacity(0.6),
                                    size: 23,
                                  ),
                                );
                              }),
                            )
                          ],
                        );
                      },
                    );
                  }),
                ],
              ),
            ),
          ),
        ));
  }
}
