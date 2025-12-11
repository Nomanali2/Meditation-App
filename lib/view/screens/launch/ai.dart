import 'package:flutter/material.dart';
import 'package:project_structure/constants/app_colors.dart';
import 'package:project_structure/constants/app_images.dart';
import 'package:project_structure/view/widget/common_image_view_widget.dart';

import 'library.dart';

class Ai extends StatelessWidget {
  const Ai({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryColor,

      appBar: AppBar(
        backgroundColor: kPrimaryColor,
        elevation: 0,
        centerTitle: true,
        automaticallyImplyLeading: true,
        title: CustomText(
          text: "AI-Meditation",
          size: 20,
          weight: FontWeight.w600,
          color: Colors.white,
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Icon(Icons.menu, color: Colors.white),
          ),
        ],
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // ⭐ AI Avatar
            const SizedBox(height: 18),

            CommonImageView(
              imagePath: Assets.imagesAi,
              height: 85,
              width: 85,
              radius: 50,
            ),

            const SizedBox(height: 18),

            // ⭐ AI Welcome Text
            CustomText(
              text:
                  "Welcome to your meditation session.\n     How are you feeling today?",
              size: 16,
              color: Colors.white,
              weight: FontWeight.w500,
            ),

            const SizedBox(height: 40),

            // ⭐ Big Mic Button
            GestureDetector(
              onTap: () {
                // TODO: voice record / speech start
              },
              child: Column(
                children: [
                  Container(
                    height: 150,
                    width: 150,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                    ),
                    child: Center(
                      child: CommonImageView(
                        imagePath: Assets.imagesMic,
                        height: 70,
                        width: 70,
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),

                  CustomText(
                    text: "Tap To Speak",
                    size: 15,
                    color: Colors.white,
                    weight: FontWeight.w500,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
