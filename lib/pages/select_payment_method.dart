import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:shoes_store/controller/cart_controller.dart';


class SelectPaymentMethodPage extends StatelessWidget {
  SelectPaymentMethodPage({super.key});

  final CartController controller =
      Get.put(CartController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leadingWidth: 65,
        backgroundColor: Color(0xfff8f9fb),
        automaticallyImplyLeading: false,
        title: Text(
          "Select a payment method",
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
      body: Column(
        children: [
          paymentTile(
            value: "Cash",
            icon: Icons.attach_money,
            title: "Cash",
          ),
      
          paymentTile(
            value: "ABA PAY",
            image: "assets/images/logos/aba.jpg", // optional logo
            title: "ABA PAY",
          ),
        ],
      ),
    );
  }

  Widget paymentTile({
    required String value,
    required String title,
    IconData? icon,
    String? image,
  }) {
    return InkWell(
      onTap: () {
        controller.selectMethod(value);
         Get.back();
      },
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 5.h),
        child: Row(
          children: [

            /// Icon or Logo
            if (icon != null)
              Icon(icon, size: 28)
            else if (image != null)
              Image.asset(image, height: 20.h),

            SizedBox(width: 15.w),

            /// Title
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),

            /// Reactive Radio
            Obx(() => Radio<String>(
                  value: value,
                  groupValue: controller.selectedMethod.value,
                  activeColor: Colors.black,
                  onChanged: (val) {
                    controller.selectMethod(val!);
                  },
                )),
          ],
        ),
      ),
    );
  }
}
