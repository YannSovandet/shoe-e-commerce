import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:shoes_store/helper/helper.dart';

import '../controller/cart_controller.dart';
import '../controller/product_controller.dart';
import 'detail_page.dart';

class FavoritePage extends StatelessWidget {
  FavoritePage({super.key});
  final ProductController controller = Get.find<ProductController>();
  final CartController cartcontroller = Get.find<CartController>();

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Color(0xfff8f9fb),
      appBar: AppBar(
        leadingWidth: 65,
        backgroundColor: Color(0xfff8f9fb),
        automaticallyImplyLeading: false,
        title: Text(
          "Favorite",
          style: TextStyle(fontSize: 20.sp),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: Obx(() {
              return controller.favoriteProducts.isNotEmpty
                  ? ListView.builder(
                      itemCount: controller.favoriteProducts.length,
                      itemBuilder: (context, index) {
                        final favproduct = controller.favoriteProducts[index];
                        return GestureDetector(
                          onTap: () => Get.to(DetailPage(product: favproduct)),
                          child: Padding(
                            padding: const EdgeInsets.only(
                                right: 15, left: 15, top: 10),
                            child: Container(
                              height: 130.h,
                              width: size.width,
                              decoration: BoxDecoration(
                                  color: Colors.white,
                                  border: Border.all(
                                      width: 1,
                                      color: Colors.black.withOpacity(0.1)),
                                  borderRadius: BorderRadius.circular(10)),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Padding(
                                      padding: EdgeInsets.only(
                                          left: 10.w,
                                          top: 10.h,
                                          bottom: 10.h,
                                          right: 10.w),
                                      child: Stack(
                                        children: [
                                          Container(
                                            height: 130.h,
                                            width: 130.w,
                                            decoration: BoxDecoration(
                                                color: Colors.grey.shade200,
                                                borderRadius:
                                                    BorderRadius.circular(10)),
                                            child: favproduct
                                                    .thumbnail.isNotEmpty
                                                ? Image.network(
                                                    favproduct.thumbnail
                                                            .startsWith('http')
                                                        ? favproduct.thumbnail
                                                        : '${Helper.baseUrl}${favproduct.thumbnail}',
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
                                          Positioned(
                                            right: -5,
                                            top: -5,
                                            child: Obx(() {
                                              // USE ID COMPARISON HERE
                                              // Inside your FavoritePage Obx:
                                              bool isFav = controller
                                                  .favoriteProducts
                                                  .any((p) =>
                                                      p.id == favproduct.id);
                                              return IconButton(
                                                onPressed: () {
                                                  controller.toggleFavorite(
                                                      favproduct);
                                                },
                                                icon: Icon(
                                                  isFav
                                                      ? Icons.favorite
                                                      : Icons.favorite_border,
                                                  color: isFav
                                                      ? Colors.redAccent
                                                      : Colors.black,
                                                  size: 23,
                                                ),
                                              );
                                            }),
                                          )
                                        ],
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(5),
                                    child: Container(
                                      padding: EdgeInsets.only(
                                          top: 10, right: 10, bottom: 10),
                                      height: 130.h,
                                      width: 230.w,
                                      decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(10)),
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            favproduct.title,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: const TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.w600),
                                          ),
                                          Text(favproduct.categoryname),
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                '\$${favproduct.price}',
                                                style: const TextStyle(
                                                    fontSize: 18,
                                                    fontWeight:
                                                        FontWeight.bold),
                                              ),
                                              // GestureDetector(
                                              //   onTap: () {
                                              //     Get.to(DetailPage(
                                              //         product: favproduct));
                                              //   },
                                              //   child: Container(
                                              //       decoration: BoxDecoration(
                                              //           color:
                                              //               Color(0xff5b9ee1),
                                              //           borderRadius:
                                              //               BorderRadius
                                              //                   .circular(15)),
                                              //       height: 30.h,
                                              //       width: 30.w,
                                              //       child: Icon(
                                              //         Icons.add,
                                              //         color: Colors.white,
                                              //       )),
                                              // )
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  )
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    )
                  : Center(
                      child: Padding(
                          padding: const EdgeInsets.only(bottom: 40),
                          child: Column(
                              spacing: 5,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.network(
                                  'https://cdn-icons-png.flaticon.com/128/2854/2854363.png',
                                  height: 100.h,
                                ),
                                SizedBox(
                                  height: 5,
                                ),
                                Text(
                                  "No favorites saved",
                                  style: TextStyle(
                                      fontSize: 25,
                                      fontWeight: FontWeight.w800),
                                ),
                                Text(
                                  "You haven't added anything to your favorites yet!\n\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\tJust look for the heart icon! ",
                                  style: TextStyle(fontSize: 14.sp),
                                ),
                                SizedBox(
                                  height: 5,
                                ),
                                GestureDetector(
                                  onTap: () {
                                    controller.currentIndex.value = 0;
                                  },
                                  child: Padding(
                                    padding: EdgeInsets.only(
                                        left: 65.w, right: 65.w),
                                    child: Container(
                                      height: 30.h,
                                      width: 270.w,
                                      decoration: BoxDecoration(
                                        borderRadius:
                                            BorderRadius.circular(8.w),
                                        color: Color(0xff599fe3),
                                      ),
                                      child: Center(
                                        child: Text(
                                          "Let's find some favorites",
                                          style: TextStyle(
                                              fontWeight: FontWeight.w600,
                                              color: Colors.white,
                                              fontSize: 16.sp),
                                        ),
                                      ),
                                    ),
                                  ),
                                )
                              ])));
            }),
          ),
        ],
      ),
    );
  }
}
