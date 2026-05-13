import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shoes_store/pages/get_start_page.dart';

import 'home_page.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    _navigateToNext();
  }

  Future<void> _navigateToNext() async {
  await Future.delayed(const Duration(seconds: 3));

  final prefs = await SharedPreferences.getInstance();
  // Force a reload from the device disk to the memory cache
  await prefs.reload(); 
  
  final String? token = prefs.getString('token');
  print("Debug: Current Token is $token");

  if (token != null && token.isNotEmpty) {
    Get.offAll(() => HomePage());
  } else {
    Get.offAll(() => const GetStartPage());
  }
}
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Container(
              height: 280.h,
              width: 280.w,
              child: Image.asset('assets/images/logos/logo_shoe.png',fit: BoxFit.cover,)),
          )
        ],
      ),
    );
  }
}