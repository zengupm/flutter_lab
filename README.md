# SSW3301 – Flutter Lab Exercises

## 1. Student Information

| Information | Details |
|---|---|
| Name | Zeng LiXin |
| University | Universiti Putra Malaysia (UPM) |
| Programme | Bachelor of Computer Science with Honours |
| Course Code | SSW3301 |
| Framework | Flutter |
| Programming Language | Dart |

## 2. Project Overview

This repository contains my Flutter laboratory exercises for SSW3301.

The application was developed progressively through seven lab exercises, starting with a simple student profile interface and extending it with reusable widgets, state management, interactive components and screen navigation.

Each lab exercise has been recorded in a separate Git commit to demonstrate the development process.

## 3. Lab Progress

| Lab | Topic | Status |
|---|---|---|
| Lab 1 | Student profile application | Completed |
| Lab 2 | Reusable Block widget | Completed |
| Lab 3 | Separate Home screen | Completed |
| Lab 4 | Light and dark mode using StatefulWidget | Completed |
| Lab 5 | Simplify and verify theme switching logic | Completed |
| Lab 6 | Interactive mood selector using setState | Completed |
| Lab 7 | Bottom navigation and shared theme switching | Completed |

## 4. Lab Descriptions

### Lab 1 – Student Profile Application

- Created a basic Flutter application.
- Displayed a circular profile image.
- Added the student name and student badge.
- Practised using Container, Row, Column and Text widgets.
- Added local image assets.

### Lab 2 – Reusable Widgets

- Created a reusable Block widget.
- Passed image paths, text and colours through constructors.
- Displayed three information cards.
- Used Expanded to distribute available horizontal space.

### Lab 3 – Separate Home Screen

- Created a separate home.dart file.
- Organised application components into different files.
- Improved code readability and maintainability.
- Practised using StatelessWidget.

### Lab 4 – Light and Dark Mode

- Implemented StatefulWidget.
- Used ThemeMode to manage application themes.
- Added a button to switch between light and dark modes.
- Used setState to update the user interface.

### Lab 5 – Theme Switching Logic

- Simplified the theme switching logic.
- Used a conditional expression to switch themes.
- Verified that both themes work correctly.
- Improved code readability.

### Lab 6 – Interactive Mood Selector

- Created a reusable MoodSelector component.
- Created a MoodItem class to store mood information.
- Implemented three selectable moods.
- Used GestureDetector to handle user interaction.
- Used setState to update the selected mood.
- Highlighted the selected mood using a border.

| Mood | Colour |
|---|---|
| Sad | Blue |
| Happy | Green |
| Angry | Red |

### Lab 7 – Bottom Navigation

- Implemented BottomNavigationBar.
- Created a second screen using AnotherScreen.
- Enabled navigation between Home and Another Page.
- Implemented theme switching on both screens.
- Maintained the selected theme when navigating between screens.
- Added widget tests for navigation and theme switching.

## 5. Application Features

- Student profile display
- Circular profile image
- Reusable information cards
- Interactive mood selection
- Light and dark mode
- Bottom navigation bar
- Multiple screens
- Scrollable interface for smaller screens

## 6. Project Structure

| File | Description |
|---|---|
| lib/main.dart | Application entry point, theme management and navigation |
| lib/block.dart | Reusable information card widget |
| lib/screen/home.dart | Student profile and main interface |
| lib/screen/another_screen.dart | Second application screen |
| lib/component/mood_selector.dart | Interactive mood selection component |
| test/widget_test.dart | Automated widget tests |
| assets/images/stailvell.webp | Profile image |
| pubspec.yaml | Project dependencies and asset configuration |

## 7. Development Tools

- Flutter SDK
- Dart
- Visual Studio Code
- Google Chrome
- Git
- GitHub

## 8. How to Run the Application

### Step 1 – Clone the repository

```bash
git clone https://github.com/zengupm/flutter_lab.git
```

### Step 2 – Open the project directory

```bash
cd flutter_lab
```

### Step 3 – Install dependencies

```bash
flutter pub get
```

### Step 4 – Run the application

```bash
flutter run -d chrome
```

## 9. Testing

### Static Code Analysis

```bash
flutter analyze
```

Result: No issues found.

### Automated Widget Testing

```bash
flutter test
```

Result: All 4 tests passed.

| Test | Result |
|---|---|
| Student profile and card layout on a small screen | Passed |
| Light and dark mode switching | Passed |
| Interactive mood selection | Passed |
| Screen navigation and shared theme switching | Passed |

## 10. Learning Outcomes

Through these laboratory exercises, I learned how to:

- Build user interfaces using Flutter widgets.
- Organise Dart source files.
- Create reusable components.
- Manage application state using StatefulWidget and setState.
- Handle user interactions.
- Implement light and dark themes.
- Navigate between multiple screens.
- Perform automated widget testing.
- Manage project versions using Git and GitHub.

## 11. Acknowledgement

This project was developed as part of the SSW3301 laboratory exercises at Universiti Putra Malaysia.

The implementation was adapted from the laboratory examples provided by Kyle Boudville, with additional personalisation, code organisation and automated testing.

Lecturer's reference repository:

https://github.com/kyle-bdvl/flutter_comp_sci