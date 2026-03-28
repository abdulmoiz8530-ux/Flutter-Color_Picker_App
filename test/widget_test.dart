// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:color_picker_app/main.dart';

void main() {
  testWidgets('Color picker smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(ColorPickerApp());

    // Verify that our app starts with "Selected Color" text.
    expect(find.text('Selected Color'), findsOneWidget);
    expect(find.text('Pick Color'), findsOneWidget);

    // Tap the 'Pick Color' button and trigger a frame.
    await tester.tap(find.text('Pick Color'));
    await tester.pumpAndSettle();

    // Verify that the color picker dialog is shown.
    expect(find.text('Pick a color'), findsOneWidget);
  });
}
