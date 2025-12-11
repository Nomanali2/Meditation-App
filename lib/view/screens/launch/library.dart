import 'package:flutter/material.dart';

class Library extends StatelessWidget {
  const Library({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff0C8A87),

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: true,
        centerTitle: true,
        title: const CustomText(
          text: "Library",
          size: 22,
          color: Colors.white,
          weight: FontWeight.bold,
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // SEARCH BOX
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30),
              ),
              child: const TextField(
                decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText: "Search exercises, activities...",
                  icon: Icon(Icons.search),
                ),
              ),
            ),

            const SizedBox(height: 20),

            const CustomText(
              text: "Categories",
              size: 18,
              weight: FontWeight.bold,
              color: Colors.white,
            ),

            const SizedBox(height: 15),

            // CATEGORY LIST
            Column(
              children: [
                categoryTile(Icons.fitness_center, "Exercises"),
                const SizedBox(height: 12),

                categoryTile(Icons.self_improvement, "Meditation"),
                const SizedBox(height: 12),

                categoryTile(Icons.nights_stay, "Sleep Music"),
                const SizedBox(height: 12),

                categoryTile(Icons.spa, "Breathing"),
                const SizedBox(height: 12),

                categoryTile(Icons.headset, "Relaxing Sounds"),
                const SizedBox(height: 12),

                categoryTile(Icons.star_rate, "Daily Activities"),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // CATEGORY TILE WIDGET
  Widget categoryTile(IconData icon, String title) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Icon(icon, size: 30, color: Colors.teal),
          const SizedBox(width: 15),

          CustomText(
            text: title,
            size: 16,
            weight: FontWeight.w600,
            color: Colors.black87,
          ),

          const Spacer(),
          const Icon(Icons.arrow_forward_ios, size: 18, color: Colors.grey),
        ],
      ),
    );
  }
}

/// --------------------------------------------
///                 CUSTOM TEXT
///  As per your style with size + weight + color
/// --------------------------------------------

class CustomText extends StatelessWidget {
  final String text;
  final double size;
  final FontWeight weight;
  final Color color;

  const CustomText({
    super.key,
    required this.text,
    required this.size,
    required this.weight,
    required this.color,
    String? fontFamily,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(fontSize: size, fontWeight: weight, color: color),
    );
  }
}
