import 'package:flutter/material.dart';

// Create a reusable information card.
class Block extends StatelessWidget {

  // Receive image, title and background colour.
  const Block(
    this.image,
    this.title, {
    super.key,
    required this.colours,
  });

  final String image;
  final String title;
  final Color colours;

  @override
  Widget build(BuildContext context) {
    return Container(
      // Add spacing inside the card.
      padding: const EdgeInsets.all(14),

      // Set the background colour.
      decoration: BoxDecoration(
        color: colours,
      ),

      // Arrange the image and text vertically.
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(image, width: 30),
          const SizedBox(height: 10),
          Text(title),
          const SizedBox(height: 10),
          const Text("Another random Text"),
        ],
      ),
    );
  }
}