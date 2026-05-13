import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../controller/product_controller.dart';

class CustomBottomnavigationbarWidget extends StatelessWidget {
  CustomBottomnavigationbarWidget({super.key});
  final ProductController controller = Get.put(ProductController());

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: controller.currentIndex.value,
      onTap: (index) => controller.changeTabIndex(index),
      type: BottomNavigationBarType.fixed,
      backgroundColor: Colors.white,
      selectedItemColor: Colors.blue, // Pink from your image
      unselectedItemColor: Colors.black.withOpacity(0.6),
      selectedLabelStyle:
          TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w600),
      unselectedLabelStyle: TextStyle(fontSize: 12.sp),
      items: [
        const BottomNavigationBarItem(
          icon: Icon(Icons.restaurant_menu_outlined),
          label: 'Food',
        ),
        const BottomNavigationBarItem(
          icon: Icon(Icons.storefront_outlined),
          label: 'Grocery',
        ),
        const BottomNavigationBarItem(
          icon: Icon(Icons.search),
          label: 'Search',
        ),
        BottomNavigationBarItem(
          icon: Badge(
            label: Text(controller.productCart.length.toString()),
            isLabelVisible: controller.productCart.isNotEmpty,
            backgroundColor: const Color(0xffe91e63),
            child: const Icon(Icons.favorite_border),
          ),
          label: 'Favorites',
        ),
        const BottomNavigationBarItem(
          icon: Icon(Icons.person_outline),
          label: 'Account',
        ),
      ],
    );
  }
}
