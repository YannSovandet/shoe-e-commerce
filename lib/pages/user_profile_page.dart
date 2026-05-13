import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../controller/profile_controller.dart';

class UserProfilePage extends StatelessWidget {
   UserProfilePage({super.key});

    final ProfileController profilecontroller = Get.put(ProfileController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xffffffff),
        title: Text("Profile", style: TextStyle(fontSize: 20.sp),),),
      backgroundColor: Color(0xffffffff),
      body: Padding(
        padding: const EdgeInsets.only(top: 20),
        child: Column(
          children: [
            Center(
              child: Stack(
                children: [
                  Container(
                    height: 110.h,
                    width: 110.w,
                    decoration: BoxDecoration(
                      image: DecorationImage(image: AssetImage('assets/images/logos/myphoto.jpg'),fit: BoxFit.cover),
                      shape: BoxShape.circle,
                    ),
                  ),
                  Positioned(
                    bottom: 0.h,
                    right: 5.w,
                    child: Container(
                      height: 30.h,
                      width: 30.h,
                      decoration: BoxDecoration(
                        border: Border.all(
                          width: 2,color: Colors.white
                        ),
                        color: Colors.blueAccent,
                        shape: BoxShape.circle
                      ),
                      child: IconButton(
                        padding: EdgeInsets.zero,
                        onPressed: (){}, icon: Icon(Icons.camera_alt_outlined,size: 20,color: Colors.white,)),
                    ),
                  )
                ],
              ),
            ),
            _builduserData(title: "Full Name",userdata: "${profilecontroller.fullName}"),
            _builduserData(title: "Email", userdata: "${profilecontroller.email}")
          ]
        )
      )
        
    );
  }

  Widget _builduserData({required String title,required String userdata}){
    return Padding(
      padding: const EdgeInsets.all(15),
      child: Column(
        spacing: 5,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,style: TextStyle(fontWeight: FontWeight.w500,fontSize: 16),),
          Container(
            padding: EdgeInsets.only(left: 20),
            height: 50.h,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                Text(userdata,style: TextStyle(fontSize: 16),),
              ],
            ),
          )
        ],
      ),
    );
  }
}