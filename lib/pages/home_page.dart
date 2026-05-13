import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:shoes_store/pages/favorite_page.dart';
import 'package:shoes_store/pages/history_page.dart';
import 'package:shoes_store/pages/profile_page.dart';

import 'package:shoes_store/pages/search_page.dart';

import '../controller/product_controller.dart';
import '../widgets/custom_homepage_widget.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});
  
  // Initialize the controller once here
  final ProductController controller = Get.put(ProductController());

  @override
  Widget build(BuildContext context) {
    // List of screens for the Bottom Navigation
    final List<Widget> pages = [
      CustomHomepageWidget(),
      FavoritePage(),
      SearchPage(),
      HistoryPage(),
      ProfilePage(),
    ];
    return Scaffold(
      
      // IndexedStack preserves the scroll position of your lists when switching tabs
      body: Obx(() => IndexedStack(
            index: controller.currentIndex.value,
            children: pages,
          )),

      bottomNavigationBar: Obx(() => Container(
            decoration: BoxDecoration(
              border: Border(top: BorderSide(color: Colors.grey.shade200, width: 1)),
            ),
            child: BottomNavigationBar(
              currentIndex: controller.currentIndex.value,
              onTap: (index) => controller.changeTabIndex(index),
              type: BottomNavigationBarType.fixed,
              backgroundColor: Colors.white,
              selectedItemColor: Colors.blue,// Pink from your image
              unselectedItemColor: Colors.black.withOpacity(0.6),
              selectedLabelStyle: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w600),
              unselectedLabelStyle: TextStyle(fontSize: 12.sp),
              items: [
                const BottomNavigationBarItem(
                  icon: Icon(Icons.home),
                  label: 'Home',
                ),
                 BottomNavigationBarItem(
                  icon: Badge(
                    smallSize: 8,
                    offset: Offset(10, 5),
                    isLabelVisible: controller.favoriteProducts.isNotEmpty,
                    backgroundColor: const Color(0xffe91e63),
                  child: Icon(Icons.favorite_border)),
                  label: 'Favorite',
                ),
                const BottomNavigationBarItem(
                  icon: Icon(Icons.search_sharp,size: 25,),
                  label: 'Search',
                ),
                BottomNavigationBarItem(
                  icon: 
                  // 
                     Icon(Icons.history),
                  
                  label: 'History',
                ),
                const BottomNavigationBarItem(
                  icon: Icon(Icons.person_outline),
                  label: 'Account',
                ),
              ],
            ),
          )),
    );
  }
}


