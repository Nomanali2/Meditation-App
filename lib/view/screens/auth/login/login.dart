import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_structure/constants/app_colors.dart';
import 'package:project_structure/constants/app_fonts.dart';
import 'package:project_structure/view/screens/auth/register/register.dart';
import 'package:project_structure/view/screens/launch/library.dart';
import '../../../../constants/app_styling.dart';
import '../../../widget/common_image_view_widget.dart';
import '../../launch/bottombar.dart';

class Login extends StatefulWidget {
  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  bool isChecked = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryColor,
      body: SingleChildScrollView(
        child: Padding(
          padding: only(context, left: 29, right: 29, top: 20),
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

              SizedBox(height: h(context, 17)),

              // Username label
              CustomText(
                text: 'Username',
                size: 15,
                color: kSecondaryColor,
                fontFamily: AppFonts.Inter,
                weight: FontWeight.w400,
              ),
              SizedBox(height: h(context, 10)),

              // Username TextField
              Container(
                height: h(context, 48),
                width: double.infinity,
                decoration: BoxDecoration(
                  border: Border.all(width: 1, color: kSecondaryColor),
                  borderRadius: BorderRadius.circular(48),
                ),
                child: Padding(
                  padding: symmetric(context, horizontal: 22),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: TextField(
                      style: TextStyle(color: kSecondaryColor, fontSize: 15),
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: "Noman",
                        hintStyle: TextStyle(
                          color: kSecondaryColor.withOpacity(0.5),
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              SizedBox(height: h(context, 15)),

              // Password label
              CustomText(
                text: 'Password',
                size: 15,
                color: kSecondaryColor,
                fontFamily: AppFonts.Inter,
                weight: FontWeight.w400,
              ),
              SizedBox(height: h(context, 10)),

              // Password TextField
              Container(
                height: h(context, 48),
                width: double.infinity,
                decoration: BoxDecoration(
                  border: Border.all(width: 1, color: kSecondaryColor),
                  borderRadius: BorderRadius.circular(48),
                ),
                child: Padding(
                  padding: symmetric(context, horizontal: 22),
                  child: TextField(
                    obscureText: true,
                    style: TextStyle(color: kSecondaryColor, fontSize: 15),
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: "********",
                      hintStyle: TextStyle(
                        color: kSecondaryColor.withOpacity(0.5),
                      ),
                    ),
                  ),
                ),
              ),

              SizedBox(height: h(context, 10)),

              // Remember + Forgot row
              Row(
                children: [
                  Checkbox(
                    value: isChecked,
                    activeColor: Colors.white,
                    checkColor: Colors.black,
                    side: BorderSide(color: kSecondaryColor, width: 2),
                    onChanged: (value) {
                      setState(() {
                        isChecked = value!;
                      });
                    },
                  ),

                  CustomText(
                    text: 'Remember Me',
                    size: 15,
                    color: kSecondaryColor,
                    fontFamily: AppFonts.Inter,
                    weight: FontWeight.w300,
                  ),

                  Spacer(),

                  GestureDetector(
                    child: CustomText(
                      text: 'Forgot password',
                      size: 15,
                      color: kSecondaryColor,
                      fontFamily: AppFonts.Inter,
                      weight: FontWeight.w300,
                    ),
                  ),
                ],
              ),

              SizedBox(height: h(context, 25)),

              // Login button
              Center(
                child: GestureDetector(
                  onTap: () {
                    Get.to(() => BottomnavigationbarScreen());
                  },
                  child: Container(
                    height: h(context, 48),
                    width: w(context, 323),
                    decoration: BoxDecoration(
                      color: kSecondaryColor,
                      borderRadius: BorderRadius.circular(48),
                    ),
                    child: Center(
                      child: CustomText(
                        text: 'Login Your Account',
                        size: 15,
                        color: kBlackColor,
                        fontFamily: AppFonts.Inter,
                        weight: FontWeight.w300,
                      ),
                    ),
                  ),
                ),
              ),

              SizedBox(height: h(context, 21)),

              // Or Divider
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

              SizedBox(height: h(context, 30)),

              // Social Icons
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

              SizedBox(height: h(context, 30)),

              // Signup link
              Center(
                child: GestureDetector(
                  onTap: () {
                    Get.to(() => Register());
                  },
                  child: CustomText(
                    text: "Don't have an account? Signup",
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
