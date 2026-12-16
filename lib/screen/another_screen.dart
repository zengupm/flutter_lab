// Adapted from Kyle Boudville's SSW3301 lab.

// Import Flutter Material Design components.
import 'package:flutter/material.dart';

// Create the second screen of the application.
class AnotherScreen extends StatelessWidget {
  // Receive the bottom navigation bar from main.dart.
  final Widget bottomBar;

  // Store whether dark mode is currently active.
  final bool isDarkMode;

  // Receive the function that changes the theme.
  final void Function() onToggleTheme;

  // Receive the required information from main.dart.
  const AnotherScreen({
    super.key,
    required this.bottomBar,
    required this.isDarkMode,
    required this.onToggleTheme,
  });

  // Build the second screen interface.
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Create the application header.
      appBar: AppBar(
        // Display the second page title.
        centerTitle: true,
        title: const Text('Another Page'),

        // Add the theme-switching button.
        actions: [
          IconButton(
            // Display the appropriate tooltip.
            tooltip: isDarkMode
                ? 'Switch to light mode'
                : 'Switch to dark mode',

            // Show a sun or moon depending on the theme.
            icon: Icon(
              isDarkMode
                  ? Icons.light_mode
                  : Icons.dark_mode,
            ),

            // Change the application theme when pressed.
            onPressed: onToggleTheme,
          ),
        ],
      ),

      // Display the placeholder provided by the lecturer.
      body: const Center(
        child: Text(
          'Fill this empty page',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      // Display the navigation bar at the bottom.
      bottomNavigationBar: bottomBar,
    );
  }
}