// Adapted from Kyle Boudville's SSW3301 lab.

// Import Flutter widgets and Material Design components.
import 'package:flutter/material.dart';

// Import the home screen from the screen folder.
import 'package:lab/screen/home.dart';

// The starting point of the application.
void main() {
  runApp(const MainPage());
}

// StatefulWidget allows the application to update its appearance.
class MainPage extends StatefulWidget {
  const MainPage({super.key});

  // Create the object that manages the application state.
  @override
  State<MainPage> createState() => _MainPageState();
}

// Store and manage the current theme.
class _MainPageState extends State<MainPage> {
  // Use light mode when the application starts.
  ThemeMode _themeMode = ThemeMode.light;

  // Switch between light mode and dark mode.
  void _toggleTheme() {
    // Tell Flutter to rebuild the interface after the change.
    setState(() {
      // If the current theme is light, change it to dark.
      if (_themeMode == ThemeMode.light) {
        _themeMode = ThemeMode.dark;
      } else {
        // Otherwise, change it back to light.
        _themeMode = ThemeMode.light;
      }
    });
  }

  // Build the application interface.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Hide the debug banner.
      debugShowCheckedModeBanner: false,

      // Define the light theme.
      theme: ThemeData.light(),

      // Define the dark theme.
      darkTheme: ThemeData.dark(),

      // Apply the currently selected theme.
      themeMode: _themeMode,

      // Display the home screen.
      home: Home(
        // Tell the home screen whether dark mode is active.
        isDarkMode: _themeMode == ThemeMode.dark,

        // Give the home screen a function to change the theme.
        onToggleTheme: _toggleTheme,
      ),
    );
  }
}