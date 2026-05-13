import 'package:flutter/material.dart';

import 'app_styles.dart';

class CustomGetStartTextWidget extends StatelessWidget {
  String title;
  String subtitale;
  CustomGetStartTextWidget({super.key,required this.title,required this.subtitale});

  @override
  Widget build(BuildContext context) {
    return Column(children: [
       Padding(
                padding: const EdgeInsets.only(left: 15),
                child: Text(
                  title,
                  style: AppStyles.primaryStartPage,
                ),
              ),
              SizedBox(
                height: 10,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 15),
                child: Text(
                  subtitale,
                  style: AppStyles.secondaryStartPage,
                ),
              ),
    ],);
  }
}