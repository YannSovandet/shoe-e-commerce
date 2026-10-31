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
  CartPage({super.key});

  final ProductController controller = Get.find<ProductController>();
  final CartController cartcontroller = Get.find<CartController>();

   String resolveImageUrl(String? path) {
  if (path == null || path.isEmpty) return '';
  if (path.startsWith('http://') || path.startsWith('https://')) return path;

  // Ensure baseUrl doesn't have a trailing slash
  final base = Helper.baseUrl.endsWith('/')
      ? Helper.baseUrl.substring(0, Helper.baseUrl.length - 1)
      : Helper.baseUrl;

  final cleanPath = path.startsWith('/') ? path.substring(1) : path;

  // Insert 'storage/' if missing
  if (!cleanPath.startsWith('storage/')) {
    return '$base/storage/$cleanPath';
  }

  return '$base/$cleanPath';
}


  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          automaticallyImplyLeading: false,
          elevation: 0,
          title: Text(
            'My Shopping bag',
            style: TextStyle(
              fontSize: 20.sp,
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
          ),
          backgroundColor: const Color(0xfff8f9fb),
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
                icon: const Icon(
                  Icons.arrow_back_ios_new_sharp,
                  size: 18,
                  color: Colors.black,
                ),
              ),
            ),
          ),
        ),
        body: Obx(() {
          if (cartcontroller.isLoading.value) {
            return const Center(child: CircularProgressIndicator());
          }

          if (cartcontroller.productCart.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.only(bottom: 70),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      "assets/images/logos/shopping-cart.png",
                      height: 100.h,
                      errorBuilder: (context, error, stackTrace) => Icon(
                        Icons.shopping_cart_outlined,
                        size: 80.sp,
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      "No carts item",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      "You haven't added anything to your cart yet!\nJust look for the add icon!",
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 14.sp, color: Colors.grey),
                    ),
                    const SizedBox(height: 15),
                    GestureDetector(
                      onTap: () => Get.back(),
                      child: Container(
                        height: 35.h,
                        width: 95.w,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: const Color(0xff599fe3),
                        ),
                        child: const Center(
                          child: Text(
                            "Browse",
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.symmetric(vertical: 10),
            itemCount: cartcontroller.productCart.length,
            itemBuilder: (context, index) {
              final cartItem = cartcontroller.productCart[index];

              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                child: Slidable(
                  key: ValueKey(cartItem.id),
                  endActionPane: ActionPane(
                    extentRatio: 0.22,
                    motion: const ScrollMotion(),
                    children: [
                      SlidableAction(
                        onPressed: (context) {
                          cartcontroller.deleteCartItem(cartItem.id);
                        },
                        backgroundColor: const Color(0xFFFE4A49),
                        foregroundColor: Colors.white,
                        icon: Icons.delete_outline,
                        label: 'Delete',
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ],
                  ),
                  child: Container(
                    padding: EdgeInsets.all(10.w),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(
                        width: 1,
                        color: Colors.black.withOpacity(0.08),
                      ),
                    ),
                    child: Row(
                      children: [
                        // Item Image Box
                        Container(
  height: 90.h,
  width: 95.w,
  decoration: BoxDecoration(
    color: Colors.grey[100],
    borderRadius: BorderRadius.circular(12),
  ),
  clipBehavior: Clip.antiAlias,
  child: (cartItem.image != null && cartItem.image!.isNotEmpty)
      ? Image.network(
          resolveImageUrl(cartItem.image),
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            debugPrint("Image Load Error: ${resolveImageUrl(cartItem.image)} | Error: $error");
            return Container(
              color: Colors.grey.shade200,
              child: const Icon(
                Icons.broken_image,
                color: Colors.grey,
              ),
            );
          },
        )
      : Container(
          color: Colors.grey.shade200,
          child: const Icon(
            Icons.image_outlined,
            color: Colors.grey,
          ),
        ),
),
                        SizedBox(width: 14.w),

                        // Item Details & Actions
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                cartItem.name,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 4),

                              // Size & Color Row
                              Row(
                                children: [
                                  Text(
                                    "Size: ${cartItem.size}",
                                    style: TextStyle(
                                      color: Colors.black.withOpacity(0.5),
                                      fontSize: 13.sp,
                                    ),
                                  ),
                                  if (cartItem.color != null &&
                                      cartItem.color!.isNotEmpty) ...[
                                    SizedBox(width: 12.w),
                                    Expanded(
                                      child: Text(
                                        "Color: ${cartItem.color}",
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          color: Colors.black.withOpacity(0.5),
                                          fontSize: 13.sp,
                                        ),
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                              const SizedBox(height: 8),

                              // Price and Quantity Counter
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    "\$${cartItem.subtotal.toStringAsFixed(2)}",
                                    style: TextStyle(
                                      fontSize: 18.sp,
                                      fontWeight: FontWeight.w700,
                                      color: Colors.black,
                                    ),
                                  ),
                                  Row(
                                    children: [
                                      // Minus Button
                                      GestureDetector(
                                        onTap: () {
                                          if (cartItem.quantity > 1) {
                                            cartcontroller.updateCartQty(
                                              cartItemId: cartItem.id,
                                              quantity: cartItem.quantity - 1,
                                            );
                                          } else {
                                            cartcontroller.deleteCartItem(cartItem.id);
                                          }
                                        },
                                        child: Container(
                                          height: 26.h,
                                          width: 26.w,
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(6),
                                            border: Border.all(
                                              width: 1,
                                              color: Colors.grey.shade400,
                                            ),
                                          ),
                                          child: const Icon(
                                            Icons.remove,
                                            size: 16,
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 10.w),
                                        child: Text(
                                          '${cartItem.quantity}',
                                          style: TextStyle(
                                            fontSize: 16.sp,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                      // Plus Button
                                      GestureDetector(
                                        onTap: () {
                                          cartcontroller.updateCartQty(
                                            cartItemId: cartItem.id,
                                            quantity: cartItem.quantity + 1,
                                          );
                                        },
                                        child: Container(
                                          height: 26.h,
                                          width: 26.w,
                                          decoration: BoxDecoration(
                                            color: const Color(0xff599fe3),
                                            borderRadius:
                                                BorderRadius.circular(6),
                                          ),
                                          child: const Icon(
                                            Icons.add,
                                            size: 16,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ),
                                    ],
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
              );
            },
          );
        }),
        bottomNavigationBar: Obx(() {
          if (cartcontroller.productCart.isEmpty) {
            return const SizedBox.shrink();
          }

          return Container(
            padding: EdgeInsets.only(
              left: 20.w,
              right: 20.w,
              top: 15.h,
              bottom: 25.h,
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 10,
                  offset: const Offset(0, -4),
                )
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomTextforCheckoutWidget(
                  title: "Subtotal",
                  price: cartcontroller.subtotal,
                ),
                SizedBox(height: 6.h),
                CustomTextforCheckoutWidget(
                  title: "Shipping",
                  price: cartcontroller.shipping,
                ),
                SizedBox(height: 6.h),
                CustomTextDiscountWidget(
                  title: "Discount",
                  discount: cartcontroller.discountPercentageLabel,
                ),
                SizedBox(height: 10.h),
                DottedLine(
                  direction: Axis.horizontal,
                  lineLength: double.infinity,
                  lineThickness: 1.0,
                  dashLength: 4.0,
                  dashColor: Colors.grey.shade400,
                  dashGapLength: 4.0,
                  dashRadius: 10.0,
                ),
                SizedBox(height: 10.h),
                CustomTextforCheckoutWidget(
                  title: "Total Cost",
                  price: cartcontroller.totalCostAferPro,
                ),
                SizedBox(height: 15.h),
                GestureDetector(
                  onTap: () {
                    Get.to(() => CheckoutPage());
                  },
                  child: Container(
                    height: 50.h,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: const Color(0xff599fe3),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Center(
                      child: Text(
                        "Checkout",
                        style: TextStyle(
                          fontSize: 18.sp,
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                )
              ],
            ),
          );
        }),
      ),
    );
  }
}