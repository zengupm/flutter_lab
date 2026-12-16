// Adapted from Kyle Boudville's SSW3301 lab.

// Import Flutter Material Design components.
import 'package:flutter/material.dart';

// Import the reusable information cards.
import 'package:lab/block.dart';

// Import the interactive mood selector.
import 'package:lab/component/mood_selector.dart';

// Create the home screen.
class Home extends StatelessWidget {
  // Store whether dark mode is currently active.
  final bool isDarkMode;

  // Receive the function that changes the application theme.
  final void Function() onToggleTheme;

  // Lab 7: Receive the bottom navigation bar.
  final Widget bottomBar;

  // Receive the required information from main.dart.
  const Home({
    super.key,
    required this.isDarkMode,
    required this.onToggleTheme,
    required this.bottomBar,
  });

  // Store the student name and profile image path.
  static const name = 'Zeng LiXin';
  static const photo = 'assets/images/stailvell.webp';

  // Print a greeting when the profile button is pressed.
  void doSomething(String name) {
    debugPrint('Hello $name');
  }

  // Build the home screen interface.
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Create the application header.
      appBar: AppBar(
        // Display a button on the left side.
        leading: IconButton(
          tooltip: 'Print greeting',
          onPressed: () {
            doSomething(name);
          },
          icon: const Icon(Icons.admin_panel_settings),
        ),

        // Display the application title in the centre.
        centerTitle: true,
        title: const Text('My first App'),

        // Display the theme button on the right side.
        actions: [
          IconButton(
            // Show the action available to the user.
            tooltip: isDarkMode
                ? 'Switch to light mode'
                : 'Switch to dark mode',

            // Show a sun in dark mode and a moon in light mode.
            icon: Icon(
              isDarkMode
                  ? Icons.light_mode
                  : Icons.dark_mode,
            ),

            // Call the theme function from main.dart.
            onPressed: onToggleTheme,
          ),
        ],
      ),

      // Allow scrolling on smaller screens.
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              // Add space above the profile image.
              const SizedBox(height: 40),

              // Display the circular profile image.
              ClipOval(
                child: Image.asset(
                  photo,
                  width: 200,
                  height: 200,
                  fit: BoxFit.cover,
                ),
              ),

              // Add space between the image and name.
              const SizedBox(height: 30),

              // Display the student name.
              const Text(
                name,
                style: TextStyle(
                  color: Color.fromARGB(255, 6, 6, 97),
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  backgroundColor: Colors.blue,
                ),
              ),

              const SizedBox(height: 10),

              // Lab 6: Display the interactive mood selector.
              // Allow the user to select sad, happy or angry.
              const MoodSelector(),

              // Add space below the mood selector.
              const SizedBox(height: 10),

              // Create the student badge.
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 19,
                  vertical: 3,
                ),

                // Set the badge colour and rounded corners.
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(10),
                ),

                // Arrange the school icon and text horizontally.
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.school,
                      size: 18,
                      color: Colors.white,
                    ),
                    SizedBox(width: 10),
                    Text(
                      'Student',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // Display three reusable information cards.
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 14),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // First card with a green background.
                    Expanded(
                      child: Block(
                        photo,
                        'random image',
                        colours: Colors.green,
                      ),
                    ),

                    // Second card with a blue background.
                    Expanded(
                      child: Block(
                        photo,
                        'random image',
                        colours: Colors.blue,
                      ),
                    ),

                    // Third card with a red background.
                    Expanded(
                      child: Block(
                        photo,
                        'random image',
                        colours: Colors.red,
                      ),
                    ),
                  ],
                ),
              ),

              // Add space at the bottom of the screen.
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),

      // Lab 7: Display the bottom navigation bar.
      // Allow users to switch between the two screens.
      bottomNavigationBar: bottomBar,
    );
  }
}