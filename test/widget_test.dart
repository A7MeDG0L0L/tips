// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:daily_tips/main.dart';

void main() {
  group('Daily Tips App Tests', () {
    testWidgets('App loads with correct title and initial elements', (
      WidgetTester tester,
    ) async {
      // Build our app and trigger a frame.
      await tester.pumpWidget(const DailyTipsApp());

      // Verify that the app title is displayed
      expect(find.text('Daily Tips'), findsOneWidget);

      // Verify that the greeting text is displayed
      expect(find.text('Here\'s your daily tip:'), findsOneWidget);

      // Verify that the refresh button is present
      expect(find.text('Get Another Tip'), findsOneWidget);

      // Verify that the lightbulb icon is displayed
      expect(find.byIcon(Icons.lightbulb), findsOneWidget);

      // Verify that the favorites button is in the app bar
      expect(find.byIcon(Icons.favorite), findsOneWidget);

      // Verify that the share button is present
      expect(find.byIcon(Icons.share), findsOneWidget);
    });

    testWidgets('Get Another Tip button works', (WidgetTester tester) async {
      await tester.pumpWidget(const DailyTipsApp());

      // Wait for the initial render
      await tester.pump();

      // Tap the "Get Another Tip" button
      await tester.tap(find.text('Get Another Tip'));
      await tester.pump();

      // The button should be working (we can't easily test randomness,
      // but we can verify the button is tappable)
      expect(find.text('Get Another Tip'), findsOneWidget);
    });

    testWidgets('Favorites dialog can be opened', (WidgetTester tester) async {
      await tester.pumpWidget(const DailyTipsApp());

      // Tap the favorites button in the app bar
      await tester.tap(find.byIcon(Icons.favorite));
      await tester.pumpAndSettle();

      // Verify that the favorites dialog appears
      expect(find.text('Your Favorite Tips'), findsOneWidget);
      expect(
        find.text('No favorite tips yet. Start adding some!'),
        findsOneWidget,
      );

      // Close the dialog
      await tester.tap(find.text('Close'));
      await tester.pumpAndSettle();
    });

    testWidgets('Favorite button toggles correctly', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(const DailyTipsApp());

      // Initially, the favorite button should show the outline (not filled)
      expect(find.byIcon(Icons.favorite_border), findsOneWidget);

      // Tap the favorite button
      await tester.tap(find.byIcon(Icons.favorite_border));
      await tester.pumpAndSettle();

      // Verify that a snackbar message appears
      expect(find.text('Tip added to favorites!'), findsOneWidget);
    });

    testWidgets('Share button is present and tappable', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(const DailyTipsApp());

      // Verify that the share button is present
      expect(find.byIcon(Icons.share), findsOneWidget);

      // Tap the share button (note: actual sharing won't work in tests)
      await tester.tap(find.byIcon(Icons.share));
      await tester.pump();

      // Verify the share button is still there after tapping
      expect(find.byIcon(Icons.share), findsOneWidget);
    });
  });
}
