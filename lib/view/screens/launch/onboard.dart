import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_structure/constants/app_colors.dart';
import 'package:project_structure/view/screens/auth/login/login.dart';
import '../../widget/Custom_text_widget.dart';
import '../../widget/common_image_view_widget.dart';

class Onboard extends StatefulWidget {
  const Onboard({super.key});

  @override
  State<Onboard> createState() => _OnboardState();
}

class _OnboardState extends State<Onboard> {
  PageController pageController = PageController();
  int currentIndex = 0;

  List<Map<String, String>> data = [
    {
      "image": "first",
      "title": "Mental Peace",
      "subtitle":
          "Discover guided meditation sessions designed to help you find inner peace and tranquility in your daily life.",
    },
    {
      "image": "second",
      "title": "Track Progress",
      "subtitle":
          "Monitor your meditation journey with detailed analytics, streaks, and achievements to keep you motivated.",
    },
    {
      "image": "third",
      "title": "Sleep Better",
      "subtitle":
          "Access calming sleep meditations and relaxing sounds to help you fall asleep faster and improve sleep quality.",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryColor,
      body: Column(
        children: [
          const SizedBox(height: 50),

          /// Skip Button
          Padding(
            padding: const EdgeInsets.only(right: 20),
            child: Align(
              alignment: Alignment.centerRight,
              child: GestureDetector(
                onTap: () {
                  Get.to(() => Login());
                },
                child: CustomText(
                  text: "Skip",
                  size: 15,
                  weight: FontWeight.w500,
                  color: Colors.white,
                ),
              ),
            ),
          ),

          Expanded(
            child: PageView.builder(
              controller: pageController,
              onPageChanged: (v) {
                setState(() {
                  currentIndex = v;
                });
              },
              itemCount: data.length,
              itemBuilder: (context, index) {
                final item = data[index];
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    /// IMAGE
                    CommonImageView(
                      imagePath: "assets/images/${item['image']}.png",
                      height: 250,
                      width: 250,
                      fit: BoxFit.contain,
                    ),

                    const SizedBox(height: 40),

                    /// TITLE
                    CustomText(
                      text: item['title']!,
                      size: 24,
                      weight: FontWeight.bold,
                      color: Colors.white,
                    ),

                    const SizedBox(height: 12),

                    /// SUBTITLE
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 32),
                      child: CustomText(
                        text: item['subtitle']!,
                        size: 14,
                        color: Colors.white70,
                        textAlign: TextAlign.center,
                      ),
                    ),

                    const SizedBox(height: 25),

                    /// DOT INDICATOR
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(
                        data.length,
                        (dotIndex) => AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          height: 6,
                          width: currentIndex == dotIndex ? 20 : 6,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 30),

                    GestureDetector(
                      onTap: () {
                        Get.to(() => Login());
                      },
                      child: Container(
                        height: 45,
                        width: 200,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(25),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CustomText(
                              text: "Get Started",
                              size: 16,
                              weight: FontWeight.w500,
                            ),
                            const SizedBox(width: 6),
                            const Icon(Icons.arrow_forward_ios, size: 14),
                          ],
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
