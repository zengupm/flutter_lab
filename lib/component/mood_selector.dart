// Adapted from Kyle Boudville's SSW3301 lab.

// Import Flutter Material Design components.
import 'package:flutter/material.dart';

// Create a class to store information about each mood.
class MoodItem {
  // Store the mood name.
  final String label;

  // Store the background colour of the mood.
  final Color colour;

  // Constructor to create a mood with a name and colour.
  const MoodItem({
    required this.label,
    required this.colour,
  });
}

// Create an interactive mood selector.
// StatefulWidget allows the selected mood to change.
class MoodSelector extends StatefulWidget {
  const MoodSelector({super.key});

  // Create the state object for the mood selector.
  @override
  State<MoodSelector> createState() => _MoodSelectorState();
}

// Manage the current mood and update the interface.
class _MoodSelectorState extends State<MoodSelector> {
  // Create a list containing three available moods.
  final List<MoodItem> _moods = const [
    MoodItem(label: 'sad', colour: Colors.blueAccent),
    MoodItem(label: 'happy', colour: Colors.greenAccent),
    MoodItem(label: 'angry', colour: Colors.red),
  ];

  // Store the index of the currently selected mood.
  // 0 = sad, 1 = happy, 2 = angry.
  int _selectedIndex = 0;

  // Change the selected mood when a button is pressed.
  void _changeMood(int index) {
    // Tell Flutter to update the interface.
    setState(() {
      _selectedIndex = index;
    });
  }

  // Build the mood selector interface.
  @override
  Widget build(BuildContext context) {
    // Get the currently selected mood from the list.
    final selectedMood = _moods[_selectedIndex];

    // Arrange the mood display and buttons vertically.
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Display the currently selected mood.
        Container(
          width: double.infinity,
          height: 120,
          alignment: Alignment.center,

          // Set the background colour and rounded corners.
          decoration: BoxDecoration(
            color: selectedMood.colour,
            borderRadius: BorderRadius.circular(16),
          ),

          // Display the selected mood name.
          child: Text(
            selectedMood.label,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,

              // Choose the text colour based on brightness.
              color: selectedMood.colour.computeLuminance() > 0.5
                  ? Colors.black
                  : Colors.white,
            ),
          ),
        ),

        // Add space between the display and buttons.
        const SizedBox(height: 16),

        // Arrange the three mood buttons horizontally.
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,

          // Automatically create one button for each mood.
          children: List.generate(_moods.length, (index) {
            // Get the mood at the current index.
            final mood = _moods[index];

            // Check whether this mood is selected.
            final bool isSelected = index == _selectedIndex;

            // Detect when the user taps a mood button.
            return GestureDetector(
              // Execute this function only when tapped.
              onTap: () {
                _changeMood(index);
              },

              // Create the appearance of each button.
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),

                // Set the button colour and shape.
                decoration: BoxDecoration(
                  color: mood.colour,
                  borderRadius: BorderRadius.circular(12),

                  // Add a black border to the selected mood.
                  border: Border.all(
                    color: isSelected
                        ? Colors.black
                        : Colors.transparent,
                    width: 1.5,
                  ),
                ),

                // Display the mood name inside the button.
                child: Text(
                  mood.label,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,

                    // Adjust the text colour for readability.
                    color: mood.colour.computeLuminance() > 0.5
                        ? Colors.black
                        : Colors.white,
                  ),
                ),
              ),
            );
          }),
        ),
      ],
    );
  }
}