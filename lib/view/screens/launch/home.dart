import 'package:flutter/material.dart';
import 'package:project_structure/constants/app_colors.dart';
import 'package:project_structure/constants/app_images.dart';
import 'package:project_structure/view/widget/common_image_view_widget.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff0C8A87),

      appBar: AppBar(
        centerTitle: true,
        automaticallyImplyLeading: false,
        elevation: 0,
        backgroundColor: Colors.transparent,
        title: Text(
          "Meditation",
          style: TextStyle(
            color: kSecondaryColor,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: const [
          Icon(Icons.menu, color: kSecondaryColor, size: 26),
          SizedBox(width: 16),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Good Evening",
                style: TextStyle(color: kSecondaryColor, fontSize: 15),
              ),
              const SizedBox(height: 4),

              Row(
                children: [
                  Expanded(
                    child: Text(
                      "Welcome Back, Sara",
                      style: TextStyle(
                        color: kSecondaryColor,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  CommonImageView(
                    imagePath: Assets.imagesSearch,
                    height: 30,
                    width: 30,
                  ),
                  const SizedBox(width: 12),

                  CommonImageView(
                    imagePath: Assets.imagesNotify,
                    height: 28,
                    width: 28,
                  ),
                ],
              ),

              const SizedBox(height: 22),

              // ---------------- FIRST GRADIENT BOX ----------------
              Container(
                height: 160,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(18),
                  image: const DecorationImage(
                    image: AssetImage(Assets.imagesContainer),
                    fit: BoxFit.cover,
                  ),
                ),
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                              "7 Day Streaks",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              "Keep it going!",
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),

                        const Spacer(),

                        Text(
                          "47\nSections",
                          textAlign: TextAlign.right,
                          style: TextStyle(
                            color: kSecondaryColor,
                            fontSize: 32,
                            height: 1.1,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),

                    const Spacer(),

                    const LinearProgressIndicator(
                      value: 0.65,
                      backgroundColor: Colors.white30,
                      color: Colors.white,
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      "65% to next milestone",
                      style: TextStyle(color: Colors.white70, fontSize: 12),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 26),

              // ---------------- EMOTION ----------------
              const Text(
                "Select Your Current Emotion",
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
              const SizedBox(height: 12),

              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 52,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      alignment: Alignment.center,
                      child: const Text(
                        "😊 Happy",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                          color: Colors.orange,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Container(
                      height: 52,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      alignment: Alignment.center,
                      child: const Text(
                        "😕 Sad",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                          color: Colors.grey,
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 28),

              // ---------------- RECOMMENDATION ----------------
              const Text(
                "Today's Recommendation",
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
              const SizedBox(height: 12),

              // ---------------- SECOND BOX ----------------
              Container(
                height: 165,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(18),
                  image: const DecorationImage(
                    image: AssetImage(Assets.imagesContainer2),
                    fit: BoxFit.cover,
                  ),
                ),
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      "Featured",
                      style: TextStyle(color: Colors.white70, fontSize: 13),
                    ),
                    SizedBox(height: 6),
                    Text(
                      "Morning Motivation",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      "Start Your Day With Positive Energy",
                      style: TextStyle(color: Colors.white70, fontSize: 12),
                    ),
                    Spacer(),
                    Row(
                      children: [
                        Icon(Icons.play_circle, color: Colors.white),
                        SizedBox(width: 6),
                        Text("Play Now", style: TextStyle(color: Colors.white)),
                        SizedBox(width: 20),
                        Icon(Icons.timer, color: Colors.white),
                        SizedBox(width: 6),
                        Text("10 Mins", style: TextStyle(color: Colors.white)),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
