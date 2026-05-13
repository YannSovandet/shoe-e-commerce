import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomTextDiscountWidget extends StatelessWidget {
  String title;
  String discount;
  CustomTextDiscountWidget({super.key,required this.title,required this.discount});

  @override
  Widget build(BuildContext context) {
    return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(
        title,
        style: TextStyle(
            fontSize: 17.sp,
            color: Colors.black.withOpacity(0.6),
            fontWeight: FontWeight.w400),
      ),
      Text(
        "$discount %",
        style: TextStyle(fontSize: 17.sp, fontWeight: FontWeight.w600),
      )
    ],
  );
  }
}