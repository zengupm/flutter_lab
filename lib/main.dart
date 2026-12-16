// Adapted from Kyle Boudville's SSW3301 lab.

// Import Flutter Material Design components.
import 'package:flutter/material.dart';

// Import the two application screens.
import 'package:lab/screen/home.dart';
import 'package:lab/screen/another_screen.dart';

// Start the application.
void main() {
  runApp(const MainPage());
}

// Use StatefulWidget to manage theme and page changes.
class MainPage extends StatefulWidget {
  const MainPage({super.key});

  // Create the state object.
  @override
  State<MainPage> createState() => _MainPageState();
}

// Manage the application state.
class _MainPageState extends State<MainPage> {
  // Start the application in light mode.
  ThemeMode _themeMode = ThemeMode.light;

  // Store the currently selected page.
  // 0 = Home
  // 1 = Another Page
  int _currentPage = 0;

  // Switch between light and dark mode.
  void _toggleTheme() {
    // Update the application theme.
    setState(() {
      _themeMode = _themeMode == ThemeMode.light
          ? ThemeMode.dark
          : ThemeMode.light;
    });
  }

  // Change the current page when a navigation icon is pressed.
  void _onTappedIcon(int index) {
    // Update the selected page and rebuild the interface.
    setState(() {
      _currentPage = index;
    });
  }

  // Create the bottom navigation bar.
  BottomNavigationBar _buildBottomNavigationBar() {
    return BottomNavigationBar(
      // Highlight the currently selected page.
      currentIndex: _currentPage,

      // Call the function when the user selects a page.
      onTap: _onTappedIcon,

      // Create the navigation items.
      items: const [
        // First navigation item for the home screen.
        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: 'Home',
        ),

        // Second navigation item for another screen.
        BottomNavigationBarItem(
          icon: Icon(Icons.airline_seat_legroom_extra_sharp),
          label: 'Another Page',
        ),
      ],
    );
  }

  // Build the main application interface.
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

      // Display the screen based on the selected page.
      home: _currentPage == 0

          // Display the home screen when the index is 0.
          ? Home(
              // Pass the current theme information.
              isDarkMode: _themeMode == ThemeMode.dark,

              // Allow the home screen to change the theme.
              onToggleTheme: _toggleTheme,

              // Display the bottom navigation bar.
              bottomBar: _buildBottomNavigationBar(),
            )

          // Display the second screen when the index is 1.
          : AnotherScreen(
              // Keep the same theme on the second screen.
              isDarkMode: _themeMode == ThemeMode.dark,

              // Allow the second screen to change the theme.
              onToggleTheme: _toggleTheme,

              // Display the bottom navigation bar.
              bottomBar: _buildBottomNavigationBar(),
            ),
    );
  }
}