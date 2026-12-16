// Import Flutter widgets and testing tools.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

// Import the application and its components.
import 'package:lab/main.dart';
import 'package:lab/component/mood_selector.dart';
import 'package:lab/screen/home.dart';
import 'package:lab/screen/another_screen.dart';

void main() {
  // Test 1: Check the student profile on a small phone.
  testWidgets('Profile and three cards fit a small phone', (tester) async {
    // Simulate a small phone screen.
    await tester.binding.setSurfaceSize(const Size(320, 480));

    // Restore the original screen size after testing.
    addTearDown(() => tester.binding.setSurfaceSize(null));

    // Start the application.
    await tester.pumpWidget(const MainPage());

    // Check the student information.
    expect(find.text('Zeng LiXin'), findsOneWidget);
    expect(find.text('Student'), findsOneWidget);

    // Check the profile image and three card images.
    expect(find.byType(Image), findsNWidgets(4));

    // Check that three information cards are displayed.
    expect(find.text('random image'), findsNWidgets(3));

    // Check that the mood selector exists.
    expect(find.byType(MoodSelector), findsOneWidget);

    // Test the greeting button.
    await tester.tap(find.byTooltip('Print greeting'));
    await tester.pump();

    // Check that no exceptions occurred.
    expect(tester.takeException(), isNull);
  });

  // Test 2: Check light and dark mode switching.
  testWidgets('Switch between light and dark mode', (tester) async {
    // Start the application.
    await tester.pumpWidget(const MainPage());

    // Check that the application starts in light mode.
    expect(find.byIcon(Icons.dark_mode), findsOneWidget);

    // Activate dark mode.
    await tester.tap(find.byIcon(Icons.dark_mode));
    await tester.pumpAndSettle();

    // Check that the sun button appears.
    expect(find.byIcon(Icons.light_mode), findsOneWidget);

    // Return to light mode.
    await tester.tap(find.byIcon(Icons.light_mode));
    await tester.pumpAndSettle();

    // Check that the moon button appears again.
    expect(find.byIcon(Icons.dark_mode), findsOneWidget);

    // Check that no exceptions occurred.
    expect(tester.takeException(), isNull);
  });

  // Test 3: Check the interactive mood selector.
  testWidgets('Select sad, happy and angry moods', (tester) async {
    // Start the application.
    await tester.pumpWidget(const MainPage());

    // Check that the mood selector exists.
    expect(find.byType(MoodSelector), findsOneWidget);

    // Check the default sad mood.
    expect(find.text('sad'), findsNWidgets(2));
    expect(find.text('happy'), findsOneWidget);
    expect(find.text('angry'), findsOneWidget);

    // Select the happy mood.
    await tester.ensureVisible(find.text('happy'));
    await tester.tap(find.text('happy'));
    await tester.pumpAndSettle();

    // Verify the happy mood.
    expect(find.text('happy'), findsNWidgets(2));
    expect(find.text('sad'), findsOneWidget);

    // Select the angry mood.
    await tester.ensureVisible(find.text('angry'));
    await tester.tap(find.text('angry'));
    await tester.pumpAndSettle();

    // Verify the angry mood.
    expect(find.text('angry'), findsNWidgets(2));
    expect(find.text('happy'), findsOneWidget);

    // Select the sad mood again.
    await tester.ensureVisible(find.text('sad'));
    await tester.tap(find.text('sad'));
    await tester.pumpAndSettle();

    // Verify the sad mood.
    expect(find.text('sad'), findsNWidgets(2));
    expect(find.text('angry'), findsOneWidget);

    // Check that no exceptions occurred.
    expect(tester.takeException(), isNull);
  });

  // Test 4: Check bottom navigation and theme consistency.
  testWidgets('Navigate between Home and Another Page', (tester) async {
    // Start the application.
    await tester.pumpWidget(const MainPage());

    // Check that the home screen appears first.
    expect(find.byType(Home), findsOneWidget);

    // Check that the navigation bar exists.
    expect(find.byType(BottomNavigationBar), findsOneWidget);

    // Check that both navigation options are available.
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Another Page'), findsOneWidget);

    // Navigate to the second screen.
    await tester.tap(
      find.byIcon(Icons.airline_seat_legroom_extra_sharp),
    );
    await tester.pumpAndSettle();

    // Check that the second screen is displayed.
    expect(find.byType(AnotherScreen), findsOneWidget);
    expect(find.text('Fill this empty page'), findsOneWidget);

    // Activate dark mode on the second screen.
    await tester.tap(find.byIcon(Icons.dark_mode));
    await tester.pumpAndSettle();

    // Check that dark mode is active.
    expect(find.byIcon(Icons.light_mode), findsOneWidget);

    // Return to the home screen.
    await tester.tap(find.byIcon(Icons.home));
    await tester.pumpAndSettle();

    // Check that the home screen appears again.
    expect(find.byType(Home), findsOneWidget);
    expect(find.text('Zeng LiXin'), findsOneWidget);

    // Check that dark mode remains active.
    expect(find.byIcon(Icons.light_mode), findsOneWidget);

    // Return to light mode.
    await tester.tap(find.byIcon(Icons.dark_mode).evaluate().isEmpty
        ? find.byIcon(Icons.light_mode)
        : find.byIcon(Icons.dark_mode));
    await tester.pumpAndSettle();

    // Check that the application returns to light mode.
    expect(find.byIcon(Icons.dark_mode), findsOneWidget);

    // Check that no exceptions occurred.
    expect(tester.takeException(), isNull);
  });
}