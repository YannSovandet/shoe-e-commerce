import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:shoes_store/controller/auth_contoller.dart';
import 'package:shoes_store/pages/splash_page.dart';

import 'controller/cart_controller.dart';
import 'controller/histrory_controller.dart';
import 'controller/product_controller.dart';
import 'controller/profile_controller.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Get.put(ProductController());
  Get.put(CartController());
  Get.put(HistoryController());
  Get.put(ProfileController());
  Get.put(AuthController());
  await dotenv.load(fileName: '.env');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(400, 830),
      builder: (context, child) =>
          GetMaterialApp(debugShowCheckedModeBanner: false, home: SplashPage()),
    );
  }
}
