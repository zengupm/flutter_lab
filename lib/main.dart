// Adapted from Kyle Boudville's SSW3301 lab.
import 'package:flutter/material.dart';
import 'package:lab/screen/home.dart';

// Start the application.
void main() {
  runApp(const Nameanything());
}

// Create the main application.
class Nameanything extends StatelessWidget {
  const Nameanything({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,

      // Display the home screen.
      home: Home(),
    );
  }
}