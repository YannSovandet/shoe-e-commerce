import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:shoes_store/controller/auth_contoller.dart';
import 'package:shoes_store/pages/languages.dart';
import 'package:shoes_store/pages/login_page.dart';
import 'package:shoes_store/pages/user_profile_page.dart';

import '../controller/profile_controller.dart';

class ProfilePage extends StatelessWidget {
  ProfilePage({super.key});
  @override
  Widget build(BuildContext context) {
    final profileController = Get.put(ProfileController());
    final authController = Get.put(AuthController());
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xffffffff),
        title: Text(
          "Profile",
          style: TextStyle(fontSize: 20.sp),
        ),
      ),
      backgroundColor: Color(0xffffffff),
      body: Padding(
        padding: const EdgeInsets.only(top: 20),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Center(
                child: Stack(
                  children: [
                    Container(
                      height: 110.h,
                      width: 110.w,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                            image: AssetImage('assets/images/logos/myphoto.jpg'),
                            fit: BoxFit.cover),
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
                            border: Border.all(width: 2, color: Colors.white),
                            color: Colors.blueAccent,
                            shape: BoxShape.circle),
                        child: IconButton(
                            padding: EdgeInsets.zero,
                            onPressed: () {},
                            icon: Icon(
                              Icons.camera_alt_outlined,
                              size: 20,
                              color: Colors.white,
                            )),
                      ),
                    )
                  ],
                ),
              ),
              SizedBox(
                height: 10,
              ),
              Obx(() => Text(
                    "${profileController.fullName}",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
                  )),
              SizedBox(
                height: 30,
              ),
              buildTextandIconsProfile(
                title: "Your Profile",
                iconleft: Icons.person_outline_outlined,
                iconright: Icons.arrow_forward_ios_rounded,
                onTap: () {
                  Get.to(UserProfilePage());
                },
              ),
              buildTextandIconsProfile(
                title: "Setting",
                iconleft: Icons.settings_outlined,
                iconright: Icons.arrow_forward_ios_rounded,
                onTap: () {},
              ),
              buildTextandIconsProfile(
                title: "Help Center",
                iconleft: Icons.help_outline_sharp,
                iconright: Icons.arrow_forward_ios_rounded,
                onTap: () {},
              ),
              buildTextandIconsProfile(
                title: "Privacy Policy",
                iconleft: Icons.lock_outline,
                iconright: Icons.arrow_forward_ios_rounded,
                onTap: () {},
              ),
              buildTextandIconsProfile(
                title: "About App",
                iconleft: Icons.info_outline,
                iconright: Icons.arrow_forward_ios_rounded,
                onTap: () {},
              ),
              buildTextandIconsProfile(
                title: "Languages",
                iconleft: Icons.language_outlined,
                iconright: Icons.arrow_forward_ios_rounded,
                onTap: () {
                  Get.to(Languages());
                },
              ),
              buildlogoutProfile(
                title: "Sign out",
                iconleft: Icons.login_outlined,
                iconright: Icons.arrow_forward_ios_rounded,
                onTap: () {
                  Get.dialog(
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Container(
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                    width: 1, color: Color(0xff92c8ff))),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(20),
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                ),
                                child: Material(
                                  child: Column(
                                    children: [
                                      SizedBox(
                                        height: 20,
                                      ),
                                      Container(
                                          height: 50,
                                          width: 50,
                                          child: Image.asset(
                                              'assets/images/logos/1828490.png')),
                                      const Text(
                                        "Sign out",
                                        style: TextStyle(
                                            fontSize: 20,
                                            fontWeight: FontWeight.w500),
                                        textAlign: TextAlign.center,
                                      ),
                                      Text(
                                        "Are you sure you want to signout?",
                                        style: TextStyle(
                                            color: Colors.black.withOpacity(0.5)),
                                        textAlign: TextAlign.center,
                                      ),
                                      const SizedBox(height: 30),
                                      //Buttons
                                      Row(
                                        children: [
                                          Expanded(
                                            child: GestureDetector(
                                              onTap: () {
                                                Get.back();
                                              },
                                              child: Container(
                                                height: 50,
                                                decoration: BoxDecoration(
                                                    border: Border.all(
                                                        width: 0.5,
                                                        color:
                                                            Color(0xff92c8ff))),
                                                child: Center(
                                                  child: Text("Cencel"),
                                                ),
                                              ),
                                            ),
                                          ),
                                          Expanded(
                                            child: GestureDetector(
                                              onTap: () {
                                                authController.logout();
                                                Get.offAll(LoginPage());
                                              },
                                              child: Container(
                                                height: 50,
                                                decoration: BoxDecoration(
                                                  border: Border.all(
                                                      width: 0.5,
                                                      color: Color(0xff92c8ff)),
                                                ),
                                                child: Center(
                                                  child: Text("Yes"),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget buildTextandIconsProfile(
      {required String title,
      required IconData iconleft,
      required IconData iconright,
      required VoidCallback onTap}) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 20, right: 5),
          child: GestureDetector(
            onTap: onTap,
            child: Container(
              color: Colors.white,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    spacing: 15,
                    children: [
                      Icon(
                        iconleft,
                        size: 30,
                        color: Color(0xff92c8ff),
                      ),
                      Text(
                        title,
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      IconButton(
                          onPressed: () {
                            onTap();
                          },
                          icon: Icon(iconright,
                              size: 17, color: Color(0xff92c8ff)))
                    ],
                  )
                ],
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 22, right: 23),
          child: Divider(
            thickness: 0.3,
            color: Color(0xff92c8ff),
          ),
        )
      ],
    );
  }

  Widget buildlogoutProfile(
      {required String title,
      required IconData iconleft,
      required IconData iconright,
      required VoidCallback onTap}) {
    return Padding(
      padding: const EdgeInsets.only(left: 20, right: 5),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          color: Colors.white,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                spacing: 15,
                children: [
                  Icon(
                    iconleft,
                    size: 30,
                    color: Color(0xff92c8ff),
                  ),
                  Text(
                    title,
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                  ),
                ],
              ),
              Row(
                children: [
                  IconButton(
                      onPressed: () {},
                      icon: Icon(iconright, size: 17, color: Color(0xff92c8ff)))
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
