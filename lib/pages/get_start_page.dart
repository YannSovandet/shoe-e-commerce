import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:shoes_store/pages/login_page.dart';
import 'package:shoes_store/widgets/app_styles.dart';
import 'package:shoes_store/widgets/stack_widget.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class GetStartPage extends StatefulWidget {
 const GetStartPage({super.key});
  

  @override
  State<GetStartPage> createState() => _GetStartPageState();
}

class _GetStartPageState extends State<GetStartPage> {
  RxInt currentIndex = 0.obs;
  PageController pageController = PageController();
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Padding(
            padding:  EdgeInsets.all(5.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding:  EdgeInsets.only(top: 50.h),
                  child: Container(
                    height: 580.h,
                    child: PageView(
                      onPageChanged: (index) {
                       
                           currentIndex.value = index;
                      },
                      controller: pageController,
                      children: [
                        StackWidget(image: 'assets/images/logos/Nike.png',title: "Start Journey \nWith Nike",subtitale: "Start,Gorgeos & Fashionable\nCollection"),
                        StackWidget(image: 'assets/images/logos/nike_page.png',title: "Follow Latest\nStyle Shoes",subtitale: "There Are Many Beautiful And\nActtrative Plants To Your Room"), 
                        StackWidget(image: 'assets/images/logos/Artboard 5.png',title: "Summer Shoes \nNike 2022",subtitale: "Amet Minim Lit Nodeseru Saku \nNandu Sit Alique Dolor"),
                      ],
                    ),
                  ),
                ),
               
                Padding(
                  padding: EdgeInsets.only(left: 15.w,right: 15.w,top: 10.h),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SmoothPageIndicator(
                        controller: pageController,
                        count: 3,
                        effect: ExpandingDotsEffect(
                            dotColor: Colors.grey.shade300,
                            activeDotColor: Color(0xff529EE2),
                            dotHeight: 8,
                            dotWidth: 18),
                        onDotClicked: (index) {
                          pageController.animateToPage(
                            index,
                            duration: Duration(microseconds: 300),
                            curve: Curves.easeInOut,
                          );
                        },
                      ),
                      Obx( () =>
                        GestureDetector(
                          onTap: () {
                          
                             if(currentIndex.value <2){
                              pageController.nextPage(duration: Duration(microseconds: 300), curve: Curves.easeInOut);
                             }
                             else{
                              Get.to(LoginPage());
                             }
                            
                          },
                          child: Container(
                            height: 50,
                            width: 150,
                            decoration: BoxDecoration(
                                color: Color(0xff529EE2),
                                borderRadius: BorderRadius.circular(30)),
                            child: Center(
                              child: Text(
                                currentIndex.value < 1 ?
                                "Get Started": "Next"   ,
                                style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.white,
                                    fontWeight: FontWeight.w500),
                              ),
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                )
              ],
            ),
          ),
        ));
  }
}
