// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
// import 'package:shoes_store/controller/cart_controller.dart';

// class VoucherPage extends StatelessWidget {
//  VoucherPage({super.key});

//   final cartController = Get.put(CartController());

//   @override
//   Widget build(BuildContext context) {
//     Size size = MediaQuery.of(context).size;
//     return GestureDetector(
//       onTap: () => FocusScope.of(context).unfocus(),
//       child: Scaffold(
//         backgroundColor: Color(0xfff8f9fb),
//         appBar: AppBar(
//               automaticallyImplyLeading: false,
//               title: Text(
//                 'Voucher',
//                 style: TextStyle(fontSize: 20.sp),
//               ),
//               backgroundColor: Color(0xfff8f9fb),
//               leading: Padding(
//                 padding: const EdgeInsets.only(left: 20),
//                 child: Container(
//                     padding: EdgeInsets.only(right: 2),
//                     height: 40.h,
//                     width: 40.w,
//                     decoration: BoxDecoration(
//                         shape: BoxShape.circle, color: Color(0xfffdfeff)),
//                     child: IconButton(
//                         onPressed: () {
//                           Get.back();
//                           FocusScope.of(context).unfocus();
//                         },
//                         icon: Icon(
//                           Icons.arrow_back_ios_new_sharp,
//                           size: 18,
//                         ))),
//               ),
//             ),
//         body: SafeArea(
//             child: Padding(
//               padding: const EdgeInsets.only(top: 10,left: 15,right: 15),
//               child: Column(
//                       children: [
//               Stack(
//                 children: [
//                   Container(
//                     height: 50.h,
//                     width: size.width,
//                     decoration: BoxDecoration(
//                         color: Colors.grey.withOpacity(0.2),
//                         borderRadius: BorderRadius.circular(15)),
//                     child: TextFormField(
//                       controller: cartController.promoController,
//                       textInputAction: TextInputAction.done,
//                       style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w500),
//                       decoration: InputDecoration(
//                           contentPadding: EdgeInsetsDirectional.symmetric(
//                               horizontal: 20.w, vertical: 12.h),
//                           hintText: "Enter Promote Code",
//                           hintStyle: TextStyle(
//                               fontSize: 16.sp,
//                               fontWeight: FontWeight.w500,
//                               color: Colors.black.withOpacity(0.4)),
//                           border: InputBorder.none),
//                     ),
//                   ),
//                   Positioned(
//                     right: 0,
//                     child: GestureDetector(
//                       onTap: () {
//                         cartController.applyPromoCode(cartController.promoController.text);
//                       //  Get.snackbar('G5 Zone', 'Apply code successful ');
//                       },
//                       child: Container(
//                         height: 50.h,
//                         width: 80.w,
//                         decoration: BoxDecoration(
//                             color: Color(0xff599fe3),
//                             borderRadius: BorderRadius.only(topRight: Radius.circular(15,),bottomRight: Radius.circular(15))),
//                         child: Center(
//                             child: Text(
//                           'Apply',
//                           style: TextStyle(
//                               fontSize: 18.sp,
//                               color: Colors.white,
//                               fontWeight: FontWeight.w600),
//                         )),
//                       ),
//                     ),
//                   )
//                 ],
//               ),
//                       ],
//                     ),
//             )),
//       ),
//     );
//   }
// }
