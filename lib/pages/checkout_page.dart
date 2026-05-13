import 'package:dotted_line/dotted_line.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:shoes_store/controller/profile_controller.dart';
import 'package:shoes_store/pages/map_page.dart';
import 'package:shoes_store/pages/review_payment.dart';
import 'package:shoes_store/widgets/custom_text_discount_widget.dart';
import 'package:shoes_store/widgets/custom_textfor_checkout_widget.dart';

import '../controller/cart_controller.dart';
import '../controller/product_controller.dart';

class CheckoutPage extends StatelessWidget {
  CheckoutPage({super.key});
  final ProductController controller = Get.find<ProductController>();
  final CartController cartcontroller = Get.find<CartController>();
    final ProfileController profilecontroller = Get.put(ProfileController());


  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Color(0xffffffff),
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
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 15, right: 15, top: 10),
              child: Container(
                width: size.width,
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15)),
                child: Padding(
                  padding: const EdgeInsets.all(15),
                  child: Column(
                    spacing: 15,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Contact Information",
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w500),
                      ),
                      Row(
                        spacing: 10,
                        children: [
                          Container(
                            height: 40.h,
                            width: 40.w,
                            decoration: BoxDecoration(
                                color: Colors.grey.shade200,
                                borderRadius: BorderRadius.circular(10)),
                            child: Icon(
                              Icons.email_outlined,
                              size: 27,
                              color: Colors.black.withOpacity(0.7),
                            ),
                          ),
                          Column(
                            spacing: 2.h,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Obx(()=> Text('${profilecontroller.fullName}')),
                              Obx(()=>
                               Text(
                                  profilecontroller.email.value,
                                  style: TextStyle(
                                      color: Colors.black.withOpacity(0.5),
                                      fontSize: 13.sp),
                                ),
                              )
                            ],
                          )
                        ],
                      ),
                      Row(
                        spacing: 10,
                        children: [
                          Container(
                            height: 40.h,
                            width: 40.w,
                            decoration: BoxDecoration(
                                color: Colors.grey.shade100,
                                borderRadius: BorderRadius.circular(10)),
                            child: Icon(
                              Icons.phone_outlined,
                              size: 27,
                              color: Colors.black.withOpacity(0.7),
                            ),
                          ),
                          Column(
                            spacing: 2.h,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("+88-967-734-521"),
                              Text(
                                "Phone",
                                style: TextStyle(
                                    color: Colors.black.withOpacity(0.5),
                                    fontSize: 13.sp),
                              )
                            ],
                          )
                        ],
                      ),
                      Text(
                        "Address",
                        style: TextStyle(
                            fontWeight: FontWeight.w700, fontSize: 16),
                      ),
                      Text(
                        'Newahall st 36,London,12908 -UK',
                        style: TextStyle(color: Colors.black.withOpacity(0.5)),
                      ),
                      GestureDetector(
                        onTap: () {
                          Get.to(MapPage());
                        },
                        child: Container(
                          height: 150.h,
                          width: size.width,
                          clipBehavior: Clip
                              .antiAlias, // Ensures the map corners are rounded
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                            border: Border.all(color: Colors.grey.shade200),
                          ),
                          child: AbsorbPointer(
                            // This prevents the user from moving the small map
                            child: GoogleMap(
                              initialCameraPosition: CameraPosition(
                                target: LatLng(
                                    11.5687, 104.8907), // Same as your MapPage
                                zoom: 14,
                              ),
                              markers: {
                                Marker(
                                  markerId: const MarkerId("preview_marker"),
                                  position: LatLng(11.5687, 104.8907),
                                ),
                              },
                              // Disable everything to make it a "Static" preview
                              zoomControlsEnabled: false,
                              myLocationButtonEnabled: false,
                              compassEnabled: false,
                              mapToolbarEnabled: false,
                            ),
                          ),
                        ),
                      ),
                      // Text(
                      //   "Payment Method",
                      //   style: TextStyle(
                      //       fontWeight: FontWeight.w700, fontSize: 16),
                      // ),
                      // Row(
                      //   spacing: 10,
                      //   children: [
                      //     Container(
                      //       height: 40.h,
                      //       width: 40.w,
                      //       decoration: BoxDecoration(
                      //           color: Colors.grey.shade200,
                      //           borderRadius: BorderRadius.circular(10)),
                      //       child: Icon(
                      //         Icons.payment_outlined,
                      //         size: 27,
                      //         color: Colors.black.withOpacity(0.7),
                      //       ),
                      //     ),
                      //     Column(
                      //       spacing: 5,
                      //       crossAxisAlignment: CrossAxisAlignment.start,
                      //       children: [
                      //         Text(
                      //           "Paypal Card",
                      //           style: TextStyle(fontWeight: FontWeight.w500),
                      //         ),
                      //         Text(
                      //           "**** **** 9857 2538",
                      //           style: TextStyle(
                      //               fontSize: 13,
                      //               color: Colors.black.withOpacity(0.5)),
                      //         )
                      //       ],
                      //     ),
                      //   ],
                      // ),
                    ],
                  ),
                ),
              ),
            ),
           
          ],
        ),
      ),

      bottomSheet: Obx(() {
  return Container(
    height: 260.h,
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

          CustomTextforCheckoutWidget(
              title: "Subtotal", price: cartcontroller.subtotal),

          CustomTextforCheckoutWidget(
              title: "Shipping", price: cartcontroller.shipping),

          CustomTextDiscountWidget(
            title: "Discount",
            discount: cartcontroller.productCart.isNotEmpty
                ? "${cartcontroller.productCart[0].discountPercentage}"
                : "0 %",
          ),

          DottedLine(
            direction: Axis.horizontal,
            lineLength: double.infinity,
            lineThickness: 1.0,
            dashLength: 4.0,
            dashColor: Colors.grey.shade400,
            dashGapLength: 4.0,
            dashRadius: 10.0,
          ),

          CustomTextforCheckoutWidget(
              title: "Total Cost",
              price: cartcontroller.totalCostAferPro),

          SizedBox(height: 3.h),

          GestureDetector(
            onTap: () {
              Get.to(ReviewPayment());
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
                  "Review Payment",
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



      // bottomNavigationBar:  Padding(
      //         padding: const EdgeInsets.only(left: 20, right: 20, top: 5, ),
      //         child: Container(child: Obx(() {
      //           return Column(
      //             spacing: 8.h,
      //             crossAxisAlignment: CrossAxisAlignment.start,
      //             children: [
      //               SizedBox(
      //                 height: 3,
      //               ),
      //               CustomTextforCheckoutWidget(
      //                   title: "Subtotal", price: cartcontroller.subtotal),
      //               CustomTextforCheckoutWidget(
      //                   title: "Shipping", price: cartcontroller.shipping),
      //               CustomTextDiscountWidget(
      //                 title: "Discount",
      //                 // This will now show "10.00%" instead of "Instance of CartController"
      //                 discount: cartcontroller.productCart.isNotEmpty
      //                     ? "${cartcontroller.productCart[0].discountPercentage}"
      //                     : "0 %",
      //               ),
      //               DottedLine(
      //                 direction: Axis.horizontal,
      //                 lineLength: double.infinity,
      //                 lineThickness: 1.0,
      //                 dashLength: 4.0, // Length of each dot/dash
      //                 dashColor: Colors.grey.shade400,
      //                 dashGapLength: 4.0, // Space between dots
      //                 dashRadius:
      //                     10.0, // Make this high to get perfect circles (dots)
      //               ),
      //               CustomTextforCheckoutWidget(
      //                   title: "Total Cost", price: cartcontroller.totalCostAferPro),
      //               SizedBox(
      //                 height: 3.h,
      //               ),
      //               GestureDetector(
      //                 onTap: () {
      //                   Get.to(ReviewPayment());


      //                   // showDialog(
      //                   //   context: context,
      //                   //   builder: (context) {
      //                   //     return Padding(
      //                   //       padding: const EdgeInsets.all(15),
      //                   //       child: Center(
      //                   //         child: Material(
      //                   //           color: Colors.transparent,
      //                   //           child: Container(
      //                   //             height: 400,
      //                   //             width: size.width,
      //                   //             decoration: BoxDecoration(
      //                   //               color: Colors.white,
      //                   //               borderRadius: BorderRadius.circular(15),
      //                   //             ),
      //                   //             child: Padding(
      //                   //               padding: const EdgeInsets.all(15),
      //                   //               child: Column(
      //                   //                 mainAxisAlignment:
      //                   //                     MainAxisAlignment.center,
      //                   //                 children: [
      //                   //                   Container(
      //                   //                     height: 140.h,
      //                   //                     width: 140.w,
      //                   //                     decoration: BoxDecoration(
      //                   //                         color: Colors.blue[100],
      //                   //                         shape: BoxShape.circle),
      //                   //                     child: Padding(
      //                   //                       padding: const EdgeInsets.all(30),
      //                   //                       child: Image.network(
      //                   //                         'https://cdn-icons-png.flaticon.com/128/2788/2788767.png',
      //                   //                         height: 50,
      //                   //                         fit: BoxFit.cover,
      //                   //                       ),
      //                   //                     ),
      //                   //                   ),
      //                   //                   const SizedBox(height: 20),
      //                   //                   Text(
      //                   //                     "Your Payment Is \n Successful",
      //                   //                     textAlign: TextAlign.center,
      //                   //                     style: TextStyle(
      //                   //                         fontSize: 20.sp,
      //                   //                         fontWeight: FontWeight.w600),
      //                   //                   ),
      //                   //                   const SizedBox(height: 30),
      //                   //                   // --- THIS BUTTON CLOSES THE DIALOG ---
      //                   //                   Container(
      //                   //                     height: 50.h,
      //                   //                     width: 200.w,
      //                   //                     child: ElevatedButton(
      //                   //                       style: ElevatedButton.styleFrom(
      //                   //                           backgroundColor:
      //                   //                               Color(0xff599fe3)),
      //                   //                       onPressed: () =>
      //                   //                           Get.to(HomePage()),
      //                   //                       child: Text("Back to shopping",
      //                   //                           style: TextStyle(
      //                   //                               fontSize: 17.sp,
      //                   //                               color: Colors.white)),
      //                   //                     ),
      //                   //                   ),
      //                   //                 ],
      //                   //               ),
      //                   //             ),
      //                   //           ),
      //                   //         ),
      //                   //       ),
      //                   //     );
      //                   //   },
      //                   // );
      //                 },
      //                 child: Container(
      //                   height: 50.h,
      //                   width: size.width,
      //                   decoration: BoxDecoration(
      //                       color: Color(0xff599fe3),
      //                       borderRadius: BorderRadius.circular(15)),
      //                   child: Center(
      //                     child: Text(
      //                       "Review Payment",
      //                       style: TextStyle(
      //                           fontSize: 18.sp,
      //                           color: Colors.white,
      //                           fontWeight: FontWeight.w500),
      //                     ),
      //                   ),
      //                 ),
      //               )
      //             ],
      //           );
      //         })),
      //       ),
    );
  }
}
