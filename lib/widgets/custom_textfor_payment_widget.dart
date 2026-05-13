import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomTextforPaymentWidget extends StatelessWidget {
  String title;
  double price;
   CustomTextforPaymentWidget({super.key,required this.price,required this.title});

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
        "\$${price.toStringAsFixed(2)}",
        style: TextStyle(fontSize: 15.sp,),
      )
    ],
  );
  }
}