import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab/main.dart';

void main() {
  // Test the student profile on a small phone screen.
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

    // Check that three cards are displayed.
    expect(find.text('random image'), findsNWidgets(3));

    // Test the greeting button.
    await tester.tap(find.byTooltip('Print greeting'));
    await tester.pump();

    // Check that no exceptions occurred.
    expect(tester.takeException(), isNull);
  });

  // Test switching between light and dark mode.
  testWidgets('Switch between light and dark mode', (tester) async {
    // Start the application.
    await tester.pumpWidget(const MainPage());

    // Check that the application starts in light mode.
    expect(find.byIcon(Icons.dark_mode), findsOneWidget);

    // Press the moon button to activate dark mode.
    await tester.tap(find.byIcon(Icons.dark_mode));
    await tester.pumpAndSettle();

    // Check that the sun button appears.
    expect(find.byIcon(Icons.light_mode), findsOneWidget);

    // Press the sun button to return to light mode.
    await tester.tap(find.byIcon(Icons.light_mode));
    await tester.pumpAndSettle();

    // Check that the moon button appears again.
    expect(find.byIcon(Icons.dark_mode), findsOneWidget);

    // Check that no exceptions occurred.
    expect(tester.takeException(), isNull);
  });
}