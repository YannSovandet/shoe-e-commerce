import 'package:dotted_line/dotted_line.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:get/get.dart';
import 'package:shoes_store/pages/checkout_page.dart';
import 'package:shoes_store/widgets/custom_text_discount_widget.dart';
import 'package:shoes_store/widgets/custom_textfor_checkout_widget.dart';

import '../controller/cart_controller.dart';
import '../controller/product_controller.dart';
import '../helper/helper.dart';

class CartPage extends StatelessWidget {
  CartPage({
    super.key,
  });
  final ProductController controller = Get.find<ProductController>();
  final CartController cartcontroller = Get.find<CartController>();

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            automaticallyImplyLeading: false,
            title: Text(
              'My Shopping bag',
              style: TextStyle(fontSize: 20.sp),
            ),
            backgroundColor: Color(0xfff8f9fb),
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
          body: Obx(() {
            if (cartcontroller.isLoading.value) {
              return const Center(child: CircularProgressIndicator());
            }
            return cartcontroller.productCart.isNotEmpty
                ? Column(
                    children: [
                      Expanded(
                        child: Container(
                          height: 400.h,
                          // color: Colors.amber,
                          child: ListView.builder(
                            shrinkWrap: true,
                            itemCount: cartcontroller.productCart.length,
                            itemBuilder: (context, index) {
                              final cartItem =
                                  cartcontroller.productCart[index];
                              return Padding(
                                padding: const EdgeInsets.only(
                                    top: 10, right: 10, left: 10, bottom: 5),
                                child: Column(
                                  children: [
                                    Slidable(
                                      key: ValueKey(cartItem
                                          .id), // Important for list stability
                                      endActionPane: ActionPane(
                                        extentRatio: 0.20,
                                        motion: const ScrollMotion(),
                                        // ADD THIS SECTION:
                                        dismissible: DismissiblePane(
                                          onDismissed: () {
                                            cartcontroller.deleteCartItem(
                                                cartItem.id);
                                          },
                                        ),
                                        children: [
                                          SlidableAction(
                                            onPressed: (context) {
                                              cartcontroller.deleteCartItem(
                                                  cartItem.id);
                                            },
                                            backgroundColor:
                                                const Color(0xFFFE4A49),
                                            foregroundColor: Colors.white,
                                            icon: Icons.delete_outline,
                                            label: 'Delete',
                                            borderRadius:
                                                BorderRadius.circular(15),
                                          ),
                                        ],
                                      ),
                                      child: Padding(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 5.w,
                                        ),
                                        child: Container(
                                          padding: EdgeInsets.only(
                                              left: 8.w, right: 8.w),
                                          decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(15),
                                              border: Border.all(
                                                  width: 1,
                                                  color: Colors.black
                                                      .withOpacity(0.1))),
                                          //color: Colors.amber,
                                          height: 110.h,
                                          width: size.width,
                                          child: Row(
                                            children: [
                                              Container(
                                                height: 95.h,
                                                width: 100.w,
                                                decoration: BoxDecoration(
                                                    color: Colors.grey[200],
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            15)),
                                                child: cartItem
                                                        .thumbnail.isNotEmpty
                                                    ? Image.network(
                                                        cartItem.thumbnail
                                                                .startsWith(
                                                                    'http')
                                                            ? cartItem.thumbnail
                                                            : '${Helper.baseUrl}${cartItem.thumbnail}',
                                                        fit: BoxFit.cover,
                                                        // This handles cases where the URL is valid but the image file is missing on the server
                                                        errorBuilder: (context,
                                                                error,
                                                                stackTrace) =>
                                                            Container(
                                                          color: Colors
                                                              .grey.shade200,
                                                          child: const Icon(
                                                              Icons
                                                                  .broken_image,
                                                              color:
                                                                  Colors.grey),
                                                        ),
                                                      )
                                                    : Container(
                                                        // This handles cases where the thumbnail string is empty
                                                        color: Colors
                                                            .grey.shade200,
                                                        child: const Icon(
                                                            Icons
                                                                .image_outlined,
                                                            color: Colors.grey),
                                                      ),
                                              ),
                                              Expanded(
                                                child: Padding(
                                                  padding: EdgeInsets.only(
                                                      top: 15.h, left: 20.w),
                                                  child: Column(
                                                    spacing: 2,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Text(cartItem.title,
                                                          maxLines: 1,
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                          style: TextStyle(
                                                              fontSize: 17.sp,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w400)),
                                                      SizedBox(
                                                        width: 12.w,
                                                      ),
                                                      Row(
                                                        spacing: 10,
                                                        children: [
                                                          Text(
                                                            "Size: ${cartItem.sizes[0]}",
                                                            style: TextStyle(
                                                                color: Colors
                                                                    .black
                                                                    .withOpacity(
                                                                        0.5)),
                                                          ),
                                                          Expanded(
                                                            child: Text(
                                                              "Color: ${cartItem.colors[0]}",
                                                              maxLines: 1,
                                                              overflow:
                                                                  TextOverflow
                                                                      .ellipsis,
                                                              style: TextStyle(
                                                                  color: Colors
                                                                      .black
                                                                      .withOpacity(
                                                                          0.5)),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                      SizedBox(
                                                        height: 0,
                                                      ),
                                                      Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceBetween,
                                                        children: [
                                                          Text(
                                                              "\$${(cartItem.price * cartItem.quantity).toStringAsFixed(2)}",
                                                              style: TextStyle(
                                                                  fontSize: 20,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600)),
                                                          Row(
                                                            spacing: 10,
                                                            children: [
                                                              GestureDetector(
                                                                onTap:
                                                                    () async {
                                                                  if (cartItem
                                                                          .quantity >
                                                                      1) {
                                                                    await cartcontroller
                                                                        .updateCartQty(
                                                                      productId:
                                                                          cartItem
                                                                              .id,
                                                                      quantity:
                                                                          -1,
                                                                    );

                                                                    cartItem
                                                                        .quantity -= 1;
                                                                  } else {
                                                                    cartcontroller.deleteCartItem(
                                                                        cartItem
                                                                            .id
                                                                        );
                                                                  }

                                                                  cartcontroller
                                                                      .productCart
                                                                      .refresh();
                                                                },
                                                                child:
                                                                    Container(
                                                                  height: 25.h,
                                                                  width: 25.w,
                                                                  decoration: BoxDecoration(
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                              5),
                                                                      border: Border.all(
                                                                          width:
                                                                              1,
                                                                          color:
                                                                              Colors.grey)),
                                                                  child: Icon(
                                                                    Icons
                                                                        .remove,
                                                                    size: 17,
                                                                  ),
                                                                ),
                                                              ),
                                                              Text(
                                                                '${cartItem.quantity}',
                                                                style: TextStyle(
                                                                    fontSize:
                                                                        20.sp),
                                                              ),
                                                              GestureDetector(
                                                                onTap:
                                                                    () async {
                                                                  await cartcontroller
                                                                      .updateCartQty(
                                                                    productId:
                                                                        cartItem
                                                                            .id,
                                                                    quantity:
                                                                        1, // 👈 delta only
                                                                  );

                                                                  cartItem
                                                                      .quantity += 1;
                                                                  cartcontroller
                                                                      .productCart
                                                                      .refresh();
                                                                },
                                                                child:
                                                                    Container(
                                                                  height: 25.h,
                                                                  width: 25.w,
                                                                  decoration:
                                                                      BoxDecoration(
                                                                          color: Color(
                                                                              0xff599fe3),
                                                                          borderRadius: BorderRadius.circular(
                                                                              5),
                                                                          border:
                                                                              Border.all(
                                                                            width:
                                                                                1,
                                                                            color:
                                                                                Color(0xff599fe3),
                                                                          )),
                                                                  child: Icon(
                                                                    Icons.add,
                                                                    size: 17,
                                                                    color: Colors
                                                                        .white,
                                                                  ),
                                                                ),
                                                              )
                                                            ],
                                                          )
                                                        ],
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    ],
                  )
                : Center(
                    child: Padding(
                    padding: const EdgeInsets.only(bottom: 70),
                    child: Column(
                      spacing: 5,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          "assets/images/logos/shopping-cart.png",
                          height: 100.h,
                        ),
                        SizedBox(
                          height: 5,
                        ),
                        Text(
                          "No carts item",
                          style: TextStyle(
                              fontSize: 25, fontWeight: FontWeight.w800),
                        ),
                        Text(
                          "You haven't added anything to your cart yet!\n\t\t\t\t\t\t\t\t\t\t\t\t\t\t Just look for the add icon!",
                          style: TextStyle(fontSize: 14.sp),
                        ),
                        SizedBox(
                          height: 5,
                        ),
                        GestureDetector(
                          onTap: () {
                            Get.back();
                          },
                          child: Container(
                            height: 32.h,
                            width: 85.w,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: Color(0xff599fe3),
                            ),
                            child: Center(
                              child: Text(
                                "Browse",
                                style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                    fontSize: 16),
                              ),
                            ),
                          ),
                        )
                      ],
                    ),
                  ));
          }),
          bottomNavigationBar: Obx(() {
            return cartcontroller.productCart.isNotEmpty
                ? Padding(
                    padding: EdgeInsets.only(bottom: 15.h),
                    child: SizedBox(
                      height: 240.h,
                      width: size.width,
                      child: Padding(
                        padding:
                            EdgeInsets.only(left: 20.w, right: 20.w, top: 15.h),
                        child: Column(
                          spacing: 9.h,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // GestureDetector(
                            //   onTap: () {
                            //     Get.to(VoucherPage());
                            //   },
                            //   child: Row(
                            //     spacing: 8,
                            //     children: [
                            //       Text(
                            //         "🎟️",
                            //         style: TextStyle(fontSize: 30),
                            //       ),
                            //       Text(
                            //         "Apply a voucher",
                            //         style: TextStyle(
                            //             fontSize: 16.sp,
                            //             fontWeight: FontWeight.w600),
                            //       ),
                            //     ],
                            //   ),
                            // ),
                            CustomTextforCheckoutWidget(
                                title: "Subtotal",
                                price: cartcontroller.subtotal),
                            CustomTextforCheckoutWidget(
                                title: "Shipping",
                                price: cartcontroller.shipping),
                            CustomTextDiscountWidget(
                              title: "Discount",
                              // This will now show "10.00%" instead of "Instance of CartController"
                              discount: cartcontroller.productCart.isNotEmpty
                                  ? "${cartcontroller.productCart[0].discountPercentage}"
                                  : "0%",
                            ),
                            DottedLine(
                              direction: Axis.horizontal,
                              lineLength: double.infinity,
                              lineThickness: 1.0,
                              dashLength: 4.0, // Length of each dot/dash
                              dashColor: Colors.grey.shade400,
                              dashGapLength: 4.0, // Space between dots
                              dashRadius:
                                  10.0, // Make this high to get perfect circles (dots)
                            ),
                            CustomTextforCheckoutWidget(
                                title: "Total Cost",
                                price: cartcontroller.totalCostAferPro),
                            SizedBox(
                              height: 3,
                            ),
                            GestureDetector(
                              onTap: () {
                                cartcontroller.checkout(
                     cartcontroller.selectedMethod.value == "cash"
                          ? "CASH"
                          : "CREDIT_CARD",
                    );
                                Get.to(CheckoutPage());
                              },
                              child: Container(
                                height: 50.h,
                                width: size.width,
                                decoration: BoxDecoration(
                                    color: Color(0xff599fe3),
                                    borderRadius: BorderRadius.circular(15)),
                                child: Center(
                                  child: Text(
                                    "Checkout",
                                    style: TextStyle(
                                        fontSize: 18.sp,
                                        color: Colors.white,
                                        fontWeight: FontWeight.w500),
                                  ),
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  )
                : SizedBox.shrink();
          })),
    );
  }
}

