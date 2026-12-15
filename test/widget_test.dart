import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab/main.dart';

void main() {
  testWidgets('Profile and three cards fit a small phone', (tester) async {
    await tester.binding.setSurfaceSize(const Size(320, 480));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(const Nameanything());
    expect(find.text('Zeng LiXin'), findsOneWidget);
    expect(find.text('Student'), findsOneWidget);
    expect(find.byType(Image), findsNWidgets(4));
    expect(find.text('random image'), findsNWidgets(3));
    await tester.tap(find.byTooltip('Print greeting'));
    await tester.pump();
    expect(tester.takeException(), isNull);
  });
}
