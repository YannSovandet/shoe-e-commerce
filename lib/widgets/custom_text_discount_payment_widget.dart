import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomTextDiscountPaymentWidget extends StatelessWidget {
   String title;
  String discount;
  CustomTextDiscountPaymentWidget({super.key,required this.discount,required this.title});

  @override
  Widget build(BuildContext context) {
    return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(
        title,
        style: TextStyle(
            fontSize: 15.sp,
            color: Colors.black.withOpacity(0.6),
          ),
      ),
      Text(
        "$discount %",
        style: TextStyle(fontSize: 15.sp, ),
      )
    ],
  );
  }
  }
