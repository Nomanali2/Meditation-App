import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_structure/constants/app_colors.dart';
import 'package:project_structure/constants/app_fonts.dart';
import 'package:project_structure/view/screens/auth/login/login.dart';
import 'package:project_structure/view/widget/Custom_text_widget.dart';
import '../../../../constants/app_styling.dart';
import '../../../widget/common_image_view_widget.dart';

class Register extends StatefulWidget {
  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  bool isChecked = false;

  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryColor,
      body: SingleChildScrollView(
        child: Padding(
          padding: only(context, left: 29, right: 29, top: 39),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: CommonImageView(
                  imagePath: "assets/images/logo.png",
                  height: h(context, 217),
                  width: w(context, 198),
                  fit: BoxFit.contain,
                ),
              ),

              SizedBox(height: h(context, 24)),

              // USERNAME
              CustomText(
                text: 'Username',
                size: 15,
                color: kSecondaryColor,
                fontFamily: AppFonts.Inter,
                weight: FontWeight.w400,
              ),
              SizedBox(height: h(context, 10)),

              TextField(
                controller: usernameController,
                style: TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  filled: false,
                  hintText: "Noman",
                  hintStyle: TextStyle(color: kSecondaryColor.withOpacity(0.6)),
                  contentPadding: EdgeInsets.symmetric(
                    vertical: 15,
                    horizontal: 20,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(48),
                    borderSide: BorderSide(color: kSecondaryColor),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(48),
                    borderSide: BorderSide(color: Colors.white),
                  ),
                ),
              ),

              SizedBox(height: h(context, 15)),

              // PASSWORD
              CustomText(
                text: 'Password',
                size: 15,
                color: kSecondaryColor,
                fontFamily: AppFonts.Inter,
                weight: FontWeight.w400,
              ),
              SizedBox(height: h(context, 10)),

              TextField(
                controller: passwordController,
                obscureText: true,
                style: TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  hintText: "Enter Password",
                  hintStyle: TextStyle(color: kSecondaryColor.withOpacity(0.6)),
                  contentPadding: EdgeInsets.symmetric(
                    vertical: 15,
                    horizontal: 20,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(48),
                    borderSide: BorderSide(color: kSecondaryColor),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(48),
                    borderSide: BorderSide(color: Colors.white),
                  ),
                ),
              ),

              SizedBox(height: h(context, 15)),

              // CONFIRM PASSWORD
              CustomText(
                text: 'Confirm Password',
                size: 15,
                color: kSecondaryColor,
                fontFamily: AppFonts.Inter,
                weight: FontWeight.w400,
              ),
              SizedBox(height: h(context, 10)),

              TextField(
                controller: confirmPasswordController,
                obscureText: true,
                style: TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  hintText: "Re-enter Password",
                  hintStyle: TextStyle(color: kSecondaryColor.withOpacity(0.6)),
                  contentPadding: EdgeInsets.symmetric(
                    vertical: 15,
                    horizontal: 20,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(48),
                    borderSide: BorderSide(color: kSecondaryColor),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(48),
                    borderSide: BorderSide(color: Colors.white),
                  ),
                ),
              ),

              SizedBox(height: h(context, 35)),

              // CREATE ACCOUNT BUTTON
              GestureDetector(
                onTap: () {
                  Get.to(() => BottomAppBar());
                },
                child: Container(
                  height: h(context, 48),
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: kSecondaryColor,
                    borderRadius: BorderRadius.circular(48),
                  ),
                  child: Center(
                    child: CustomText(
                      text: 'Create Account',
                      size: 15,
                      color: kBlackColor,
                      fontFamily: AppFonts.Inter,
                      weight: FontWeight.w300,
                    ),
                  ),
                ),
              ),

              SizedBox(height: h(context, 20)),

              // OR DIVIDER
              Row(
                children: [
                  Expanded(child: Divider(color: kSecondaryColor)),
                  SizedBox(width: 10),
                  CustomText(
                    text: 'Or',
                    size: 15,
                    color: kSecondaryColor,
                    fontFamily: AppFonts.Inter,
                    weight: FontWeight.w300,
                  ),
                  SizedBox(width: 10),
                  Expanded(child: Divider(color: kSecondaryColor)),
                ],
              ),

              SizedBox(height: h(context, 35)),

              // SOCIAL ICONS
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: () {
                      Get.to(() => BottomAppBar());
                    },
                    child: CommonImageView(
                      imagePath: "assets/images/apple.png",
                      height: h(context, 60),
                      width: w(context, 60),
                      fit: BoxFit.contain,
                    ),
                  ),
                  SizedBox(width: w(context, 22)),
                  GestureDetector(
                    onTap: () {
                      Get.to(() => BottomAppBar());
                    },
                    child: CommonImageView(
                      imagePath: "assets/images/gogle.png",
                      height: h(context, 60),
                      width: w(context, 60),
                      fit: BoxFit.contain,
                    ),
                  ),
                  SizedBox(width: w(context, 22)),
                  GestureDetector(
                    onTap: () {
                      Get.to(() => BottomAppBar());
                    },
                    child: CommonImageView(
                      imagePath: "assets/images/facebook.png",
                      height: h(context, 60),
                      width: w(context, 60),
                      fit: BoxFit.contain,
                    ),
                  ),
                ],
              ),

              SizedBox(height: h(context, 35)),

              // LOGIN NAVIGATION
              Center(
                child: GestureDetector(
                  onTap: () {
                    Get.to(() => Login());
                  },
                  child: CustomText(
                    text: 'Already Have Account? Login',
                    size: 15,
                    color: kSecondaryColor,
                    fontFamily: AppFonts.Inter,
                    weight: FontWeight.w300,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
