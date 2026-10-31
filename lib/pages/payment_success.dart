import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:shoes_store/controller/cart_controller.dart';
import 'package:shoes_store/pages/home_page.dart';

import '../controller/histrory_controller.dart';

// ignore: must_be_immutable
class PaymentSuccess extends StatelessWidget {
   PaymentSuccess({super.key});

  final HistoryController historyController = Get.put(HistoryController());
  CartController cartController = Get.find<CartController>();


  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      appBar: AppBar(
        leadingWidth: 65,
        backgroundColor: Color(0xfff8f9fb),
        automaticallyImplyLeading: false,
        title: Text(
          "Payment detail",
          style: TextStyle(fontSize: 20.sp),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.only(top: 15,left: 15,right: 15,bottom: 40),
        child: Column(
          spacing: 10,
          children: [
            Expanded(
              flex: 12,
              child: Container(
                width: size.width,
                decoration: BoxDecoration(
                   color: Colors.white,
                  borderRadius: BorderRadius.circular(10)
                ),
                child: Padding(
                  padding: const EdgeInsets.only(top: 25),
                  child: Column(
                    children: [
                      Column(
                        children: [
                          Container(
                            height: 100.h,
                            width: 100.w,
                            decoration: BoxDecoration(
                             shape: BoxShape.circle,
                              border: Border.all(width: 10,color: Colors.greenAccent.shade100)
                            ),
                            child: Image.network("https://cdn-icons-png.flaticon.com/128/5610/5610944.png")),
                            Text("Payment Successful",style: TextStyle(fontSize: 17,fontWeight: FontWeight.w700),),
                            Text("Successful Paid",style: TextStyle(fontSize: 14,color: Colors.black.withOpacity(0.5))),
                        ],
                      
                      ),
                      SizedBox(height: 10,),
                      Padding(
                        padding: const EdgeInsets.all(15),
                        child: Column(
                          spacing: 10,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text("DETIAL",style: TextStyle(fontSize: 16,fontWeight: FontWeight.w600)),

                              ],
                            ),
                             SizedBox(height: 5,),
                            _buildText(title: "Transaction ID",subtitle: "123456789"),
                            _buildText(title: "Time", subtitle: "10:00 Am"),
                            _buildText(title: "Date", subtitle: "Mar 20,2026"),
                            _buildText(title: "Payment Method", subtitle: "Credid Card"),
                            _buildText(title: "Store Name", subtitle: "G5 Zone!"),
                            _buildText(title: "Session ID", subtitle: "GGTER3746"),
                            _buildTextTotal(title: "Total Amount", subtitle:"\$ ${cartController.totalCostAferPro.toStringAsFixed(2)}")
                            
                  
                          ],
                        ),
                      )
                    ],
                  ),
                ),
               
              ),
            ),
            
             Expanded(
              child: GestureDetector(
                onTap: () => Get.offAll(HomePage()),
                child: Container(
                  decoration: BoxDecoration(
                    color: Color(0xff599fe3),
                    borderRadius: BorderRadius.circular(10)
                  ),
                  child: Center(child: Text("Done",style: TextStyle(color: Colors.white,fontSize: 17,fontWeight: FontWeight.w600),)),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildText({required String title,required String subtitle}){
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(title,style: TextStyle(fontSize: 15),),
            Text(subtitle),
          ],
        ),
        SizedBox(height: 10,),
        Divider(color: Colors.black.withOpacity(0.1),)
      ],
    );
  }
   Widget _buildTextTotal({required String title,required String subtitle}){
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(title,style: TextStyle(fontSize: 15),),
            Text(subtitle),
          ],
        ),
      ],
    );
  }
}