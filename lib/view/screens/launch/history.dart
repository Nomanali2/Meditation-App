import 'package:flutter/material.dart';
import 'package:project_structure/constants/app_colors.dart';
import '../../widget/Custom_text_widget.dart';

class History extends StatelessWidget {
  const History({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff0C8A87),

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        automaticallyImplyLeading: false,
        title: CustomText(
          text: "History",
          size: 20,
          weight: FontWeight.bold,
          color: kSecondaryColor,
        ),
        actions: const [
          Icon(Icons.menu, color: kSecondaryColor),
          SizedBox(width: 16),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ---------------- STATS BOX ----------------
              Container(
                height: 130,
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xff066f6c),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: "This Month",
                      size: 15,
                      color: Colors.white,
                    ),
                    const SizedBox(height: 10),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _statItem("45", "Session"),
                        _statItem("8.5 h", "Total Time"),
                        _statItem("92%", "Completion"),
                      ],
                    ),

                    const Spacer(),

                    Align(
                      alignment: Alignment.bottomRight,
                      child: CustomText(
                        text: "View Stats",
                        size: 13,
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // ---------------- FILTER TABS ----------------
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _filterChip("All Time", true),
                  _filterChip("This Week", false),
                  _filterChip("This Month", false),
                ],
              ),

              const SizedBox(height: 20),

              // ---------------- TODAY HEADER ----------------
              Row(
                children: [
                  const Icon(
                    Icons.calendar_today,
                    color: Colors.white,
                    size: 18,
                  ),
                  const SizedBox(width: 8),
                  CustomText(
                    text: "Today, Nov 26",
                    size: 15,
                    color: Colors.white,
                  ),
                ],
              ),

              const SizedBox(height: 14),

              // ---------------- LIST ITEMS ----------------
              _historyCard(
                emoji: "😊",
                title: "Morning Motivation",
                subtitle: "Focus",
                time: "08:30 AM",
              ),

              _historyCard(
                emoji: "🥰",
                title: "Afternoon Calm",
                subtitle: "Stress Relief",
                time: "01:00 PM",
              ),

              _historyCard(
                emoji: "😴",
                title: "Deep Sleep Meditation",
                subtitle: "Sleep",
                time: "10:00 PM",
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  // ---------------- STATS ITEM WIDGET ----------------
  Widget _statItem(String value, String label) {
    return Column(
      children: [
        CustomText(
          text: value,
          size: 20,
          weight: FontWeight.bold,
          color: Colors.white,
        ),
        const SizedBox(height: 3),
        CustomText(text: label, size: 13, color: Colors.white70),
      ],
    );
  }

  // ---------------- FILTER CHIP WIDGET ----------------
  Widget _filterChip(String text, bool isSelected) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
      decoration: BoxDecoration(
        color: isSelected ? Colors.white : Colors.white24,
        borderRadius: BorderRadius.circular(30),
      ),
      child: CustomText(
        text: text,
        size: 13,
        color: isSelected ? Colors.black : Colors.white,
        weight: FontWeight.w500,
      ),
    );
  }

  // ---------------- HISTORY CARD WIDGET ----------------
  Widget _historyCard({
    required String emoji,
    required String title,
    required String subtitle,
    required String time,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xff066f6c),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // EMOJI + TITLE ROW
          Row(
            children: [
              Text(emoji, style: const TextStyle(fontSize: 26)),
              const SizedBox(width: 14),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: title,
                    size: 16,
                    weight: FontWeight.bold,
                    color: Colors.white,
                  ),
                  const SizedBox(height: 3),
                  CustomText(text: subtitle, size: 13, color: Colors.white70),
                ],
              ),

              const Spacer(),

              const Icon(Icons.check_circle, color: Colors.white, size: 22),
            ],
          ),

          const SizedBox(height: 16),

          // TIMER ROW
          Row(
            children: [
              const Icon(Icons.timer, color: Colors.white70, size: 17),
              const SizedBox(width: 6),

              CustomText(text: "10 Min", size: 13, color: Colors.white70),

              const SizedBox(width: 20),

              const Icon(Icons.access_time, color: Colors.white70, size: 17),
              const SizedBox(width: 6),

              CustomText(text: time, size: 13, color: Colors.white70),

              const Spacer(),

              const Icon(
                Icons.play_circle_outline,
                color: Colors.white,
                size: 26,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
