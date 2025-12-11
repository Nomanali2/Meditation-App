import 'package:flutter/material.dart';
import 'package:project_structure/constants/app_colors.dart';
import 'package:project_structure/constants/app_images.dart';
import 'package:project_structure/view/widget/common_image_view_widget.dart';

import 'library.dart';

class Profile extends StatelessWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryColor,
      appBar: AppBar(
        backgroundColor: kPrimaryColor,
        elevation: 0,
        centerTitle: true,
        leading: Icon(Icons.arrow_back, color: Colors.white),
        title: CustomText(
          text: "Profile",
          color: Colors.white,
          size: 20,
          weight: FontWeight.w600,
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Icon(Icons.menu, color: Colors.white),
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // =============================
            // USER CARD
            // =============================
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      // Profile Image
                      CommonImageView(
                        imagePath: Assets.imagesUser,
                        height: 60,
                        width: 60,
                        radius: 50,
                      ),

                      const SizedBox(width: 12),

                      // Column(
                      //   crossAxisAlignment: CrossAxisAlignment.start,
                      //   children: [
                      //     CustomText(
                      //       text: "Sara Johnson",
                      //       size: 18,
                      //       weight: FontWeight.bold,
                      //     ),
                      //     CustomText(
                      //       text: "sara.johnson@email.com",
                      //       size: 13,
                      //       color: Colors.grey,
                      //     ),

                      //     const SizedBox(height: 6),
                      //     // Free Plan Chip
                      //     Container(
                      //       padding: const EdgeInsets.symmetric(
                      //           horizontal: 12, vertical: 4),
                      //       decoration: BoxDecoration(
                      //         color: Colors.teal.shade100,
                      //         borderRadius: BorderRadius.circular(20),
                      //       ),
                      //       child: CustomText(
                      //         text: "Free Plan",
                      //         color: Colors.teal,
                      //       size: 12,
                      //       ),
                      //     )
                      //   ],
                      // ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // Stats Row
                  // Row(
                  //   mainAxisAlignment: MainAxisAlignment.spaceAround,
                  //   children: [
                  //     _statItem("45", "Sessions"),
                  //     _statItem("8.5h", "Total Time"),
                  //     _statItem("7", "Day Streak"),
                  //   ],
                  // )
                ],
              ),
            ),

            const SizedBox(height: 20),

            // =============================
            // PREMIUM CARD
            // =============================
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.pinkAccent, Colors.orangeAccent],
                ),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Row(
                children: [
                  CommonImageView(
                    imagePath: Assets.imagesDiamond,
                    height: 50,
                    width: 50,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: CustomText(
                      text: "Upgrade to Premium\nUnlock all features & content",
                      color: Colors.white,
                      size: 15,
                      weight: FontWeight.w600,
                    ),
                  ),
                  Icon(Icons.arrow_forward_ios, color: Colors.white),
                ],
              ),
            ),

            SizedBox(height: 30),

            CustomText(
              text: "Account Settings",
              size: 18,
              weight: FontWeight.bold,
              color: Colors.white,
            ),
            const SizedBox(height: 10),

            _settingItem(
              Icons.edit,
              "Edit Profile",
              "Update your personal info",
            ),
            _settingItem(
              Icons.notifications,
              "Notification",
              "Manage your alerts",
            ),
            _settingItem(Icons.emoji_events, "Achievement", "View your badges"),

            const SizedBox(height: 25),

            CustomText(
              text: "Preference",
              size: 18,
              weight: FontWeight.bold,
              color: Colors.white,
            ),
            const SizedBox(height: 10),

            _settingItem(Icons.language, "Language", "English"),
          ],
        ),
      ),
    );
  }

  // reusable tile
  Widget _settingItem(IconData icon, String title, String subtitle) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.teal.shade700,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: Colors.white.withOpacity(0.2),
            child: Icon(icon, color: Colors.white),
          ),
          const SizedBox(width: 12),
          // Expanded(
          //   // child: CustomText(
          //   //   text: "$title\n$subtitle",
          //   //   color: Colors.white,
          //   //   size: 14,
          //   // ),
          // ),
          Icon(Icons.arrow_forward_ios, color: Colors.white, size: 18),
        ],
      ),
    );
  }

  // stats widget
  // Widget _statItem(String value, String title) {
  // return Column(
  //   children: [
  //     CustomText(
  //       text: value,
  //       size: 18,
  //       weight: FontWeight.bold,
  //     ),
  //     CustomText(
  //       text: title,
  //       size: 13,
  //       color: Colors.grey,
  //     )
  //   ],
  // );
  // }
}
