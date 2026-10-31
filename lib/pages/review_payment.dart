import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:shoes_store/controller/profile_controller.dart';
import 'package:shoes_store/pages/payment_success.dart';
import 'package:shoes_store/pages/select_payment_method.dart';
import 'package:shoes_store/widgets/custom_text_discount_payment_widget.dart';
import 'package:shoes_store/widgets/custom_textfor_payment_widget.dart';

import '../controller/cart_controller.dart';

// ignore: must_be_immutable
class ReviewPayment extends StatelessWidget {
  ReviewPayment({
    super.key,
  });
  TextEditingController cartTextContoller = TextEditingController();
  final CartController cartcontroller = Get.find<CartController>();
  ProfileController profileController = Get.put(ProfileController());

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
          "Checkout",
          style: TextStyle(fontSize: 20.sp),
        ),
        leading: Padding(
          padding: const EdgeInsets.only(left: 20),
          child: Container(
              padding: EdgeInsets.only(right: 2),
              height: 40.h,
              width: 40.w,
              decoration: BoxDecoration(
                  shape: BoxShape.circle, color: Color(0xffffffff)),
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
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 10,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Payment Method",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                  GestureDetector(
                    onTap: () {
                      Get.to(SelectPaymentMethodPage());
                    },
                    child: Text(
                      "Change",
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                    ),
                  )
                ],
              ),
              Container(
                padding: EdgeInsets.only(left: 10, right: 10),
                height: 50,
                width: size.width,
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                        width: 1, color: Colors.black.withOpacity(0.2))),
                child: _buildpaymethod()
              ),
              SizedBox(
                height: 5,
              ),
              Text(
                "Order summary",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              Obx(() {
                if (cartcontroller.productCart.isEmpty) {
                  return Text("No products in cart");
                }

                return Column(
                  children: cartcontroller.productCart.map((product) {
                    return Column(
                      spacing: 10,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Text(
                                  "×${product.quantity},",
                                  style: TextStyle(fontSize: 15),
                                ),
                                Text(
                                  " ${product.name}",
                                  style: TextStyle(fontSize: 15),
                                ),
                              ],
                            ),
                            Text(
                              " \$${product.price}",
                              style: TextStyle(fontSize: 15),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Text(
                                "${cartcontroller.productCart[0].discountPercent} % "),
                            Text(
                                "Size: ${cartcontroller.productCart[0].size[0]} "),
                          ],
                        ),
                        Text(
                            "Colors: ${cartcontroller.productCart[0].color}"),
                        Divider(
                          height: 0.5,
                        )
                      ],
                    );
                  }).toList(),
                );
              }),
              CustomTextforPaymentWidget(
                  title: "Subtotal", price: cartcontroller.subtotal),
              CustomTextforPaymentWidget(
                  title: "Shipping", price: cartcontroller.shipping),
              CustomTextDiscountPaymentWidget(
                title: "Discount",
                // This will now show "10.00%" instead of "Instance of CartController"
                discount: cartcontroller.productCart.isNotEmpty
                    ? "${cartcontroller.productCart[0].discountPercent}"
                    : "0%",
              ),
            ],
          ),
        ),
      ),
      bottomSheet: Obx(() {
        return Container(
          height: 140.h,
          padding: const EdgeInsets.only(left: 20, right: 20, top: 5),
          decoration: const BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 10,
              )
            ],
          ),
          child: SafeArea(
            child: Column(
              spacing: 10,
              mainAxisSize: MainAxisSize.min, // 🔥 THIS FIXES IT
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 3),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Total",
                      style: TextStyle(
                          fontSize: 17.sp, fontWeight: FontWeight.w700),
                    ),
                    Text(
                      "\$ ${cartcontroller.totalCostAferPro.toStringAsFixed(2)}",
                      style: TextStyle(
                          fontSize: 17.sp, fontWeight: FontWeight.w600),
                    )
                  ],
                ),
                GestureDetector(
                  onTap: (){
                    Get.offAll(PaymentSuccess());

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
                        "Payment",
                        style: TextStyle(
                          fontSize: 18.sp,
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }

  Widget _buildpaymethod() {
    return Obx(() {
      String method = cartcontroller.selectedMethod.value;

      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(
                method == "Cash" ? Icons.attach_money : Icons.payment,
              ),
              SizedBox(width: 10),
              Text(
                method == "Cash" ? "Cash" : "ABA PAY",
                style: TextStyle(fontSize: 15),
              ),
            ],
          ),
          Text(
            "\$ ${cartcontroller.totalCostAferPro.toStringAsFixed(2)}",
            style: TextStyle(fontSize: 15),
          ),
        ],
      );
    });
  }
}
