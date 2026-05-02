// This is a basic Flutter widget test.

import 'package:flutter_test/flutter_test.dart';

import 'package:gr_pr/main.dart'; // Name from pubspec.yaml

void main() {
  testWidgets('App loads smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const GrPrApp());

    // Verify that our main text exists.
    expect(find.text('Main Menu'), findsOneWidget);
  });
}
