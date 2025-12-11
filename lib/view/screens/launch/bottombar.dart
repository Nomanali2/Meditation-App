import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/state_manager.dart';
import 'package:project_structure/view/screens/launch/ai.dart';
import 'package:project_structure/view/screens/launch/history.dart';
import 'package:project_structure/view/screens/launch/library.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/app_images.dart';
import '../../../constants/app_styling.dart';
import '../../widget/common_image_view_widget.dart';
import 'home.dart';
import 'profile.dart';

class BottomnavigationbarScreen extends StatefulWidget {
  const BottomnavigationbarScreen({super.key});

  @override
  State<BottomnavigationbarScreen> createState() =>
      _BottomnavigationbarScreenState();
}

class _BottomnavigationbarScreenState extends State<BottomnavigationbarScreen> {
  int _selectedIndex = 0;

  static List<Widget> _screens = <Widget>[
    Home(),
    Library(),
    History(),
    Profile(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool isKeyboardOpen = MediaQuery.of(context).viewInsets.bottom > 0;
    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: isKeyboardOpen
          ? SizedBox.shrink()
          : InkWell(
              onTap: () {
                Get.to(Ai());
              },
              child: Padding(
                padding: only(context, top: 25),
                child: CommonImageView(
                  imagePath: Assets.imagesButton,
                  height: 60,
                  width: 60,
                  fit: BoxFit.contain,
                ),
              ),
            ),
      backgroundColor: kPrimaryColor.withOpacity(0.7),
      body: _screens.elementAt(_selectedIndex),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(),
        child: BottomAppBar(
          height: h(context, 65),
          color: kPrimaryColor.withOpacity(0.7),
          elevation: 0,
          child: Padding(
            padding: symmetric(context, horizontal: 11.45),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,

              children: [
                _buildNavItem(Assets.imagesHome, Assets.imagesHome, "Home", 0),

                _buildNavItem(
                  Assets.imagesLibrary,
                  Assets.imagesLibrary,
                  "Favourites",
                  1,
                ),
                SizedBox(width: w(context, 25)),
                _buildNavItem(
                  Assets.imagesHistory,
                  Assets.imagesHistory,
                  "Messages",
                  2,
                ),

                _buildNavItem(
                  Assets.imagesProfile,
                  Assets.imagesProfile,
                  "Profile",
                  3,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(
    String Icon,
    String Iconcolored,
    String label,
    int index,
  ) {
    return InkWell(
      onTap: () => _onItemTapped(index),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CommonImageView(
            imagePath: _selectedIndex == index ? Iconcolored : Icon,
            height: 24,
            width: 24,
            fit: BoxFit.contain,
          ),

          //         CustomText(
          //   text: label,
          //   size: _selectedIndex == index ? 12 : 11.45,
          //   lineHeight: 1.3,   // <-- yahan sirf double
          //   weight: _selectedIndex == index ? FontWeight.w600 : FontWeight.w400,
          //   color: _selectedIndex == index
          //       ? kPrimaryColor
          //       : const Color(0xff6F767E),
          // )
        ],
      ),
    );
  }
}
