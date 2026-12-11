import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:campus_app/main.dart';

void main() {
  testWidgets('Sign-up form displays validation errors when submitted empty',
      (WidgetTester tester) async {
    await tester.pumpWidget(const CampusApp());

    // Verify the Sign-Up screen loads initially
    expect(find.text('Create Campus Account'), findsOneWidget);

    // Tap the Sign Up button without entering any text
    await tester.tap(find.widgetWithText(FilledButton, 'Sign Up'));
    await tester.pump();

    // Verify all 5 required field errors appear
    expect(find.text('Required'), findsNWidgets(5));
  });  
}