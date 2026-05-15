// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:core_pro/main.dart';

void main() {
  testWidgets('App starts on Login Screen smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const CoreProApp());

    // Verify that our login screen text is present.
    expect(find.text('Welcome Back'), findsOneWidget);
    expect(find.text('Sign in to your professional workspace'), findsOneWidget);

    // Verify that we have an email address field.
    expect(find.text('Email Address'), findsOneWidget);
    
    // Verify that we don't have the signup specific text yet.
    expect(find.text('Create Account'), findsNothing);
  });
}
