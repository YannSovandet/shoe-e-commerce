import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomTextforCheckoutWidget extends StatelessWidget {
  String title;
  double price;
  CustomTextforCheckoutWidget({super.key,required this.title,required this.price});

  @override
  Widget build(BuildContext context) {
    return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(
        title,
        style: TextStyle(
            fontSize: 18.sp,
            color: Colors.black.withOpacity(0.6),
            fontWeight: FontWeight.w400),
      ),
      Text(
        "\$${price.toStringAsFixed(2)}",
        style: TextStyle(fontSize: 17.sp, fontWeight: FontWeight.w600),
      )
    ],
  );
  }
}