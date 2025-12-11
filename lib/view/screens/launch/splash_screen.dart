import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_structure/constants/app_colors.dart';
import 'package:project_structure/constants/app_styling.dart';
import 'package:project_structure/view/widget/common_image_view_widget.dart';
import '../../../controller/splashcontroller.dart';

class SplashScreen extends StatelessWidget {
  final SplashController controller = Get.put(SplashController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryColor,
      appBar: AppBar(backgroundColor: kPrimaryColor),
      body: Center(
        child: CommonImageView(
          imagePath: "assets/images/logo.png",
          height: h(context, 352),
          width: w(context, 351),
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}
