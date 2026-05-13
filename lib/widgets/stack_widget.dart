import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shoes_store/widgets/custom_get_start_text_widget.dart';

import 'app_styles.dart';

class StackWidget extends StatelessWidget {
  String image = '';
  String title;
  String subtitale;
 

  StackWidget({super.key,required this.image,required this.title,required this.subtitale});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        Positioned(
          top: 50.h,
          child: Center(
              child: Text(
            "NIKE",
            style: TextStyle(
                fontSize: 160.sp, color: Colors.grey.withOpacity(0.2)),
          )),
        ),
        Positioned(
            top: 0.h,
            right: -8.w,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                    padding: EdgeInsets.all(10),
                    height: 350.h,
                    width: size.width,
                    child: Image.asset(
                      image,
                      fit: BoxFit.cover,
                    ),
                    ),
                    SizedBox(height: 40,),
                    Padding(
                padding: const EdgeInsets.only(left: 15),
                child: Text(
                  title,
                  style: AppStyles.primaryStartPage,
                ),
              ),
              SizedBox(
                height: 10.h,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 15),
                child: Text(
                  subtitale,
                  style: AppStyles.secondaryStartPage,
                ),
              ),
              ],
            )),
        Positioned(
            left: 40.h, top: 75.h, child: _buildContainer(Color(0xff81C2F8))),
        Positioned(
            left: 17.h, bottom: 225.h, child: _buildContainer(Color(0xff81C2F8))),
        Positioned(
            right: 30.h, bottom: 270.h, child: _buildContainer(Color(0xff81C2F8)))
      ],
    );
  }

  Widget _buildContainer(Color color) {
    return Container(
      height: 12.h,
      width: 12.w,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}
