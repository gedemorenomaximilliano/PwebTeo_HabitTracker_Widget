import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:habit_tracker_187241024/main.dart';

void main() {
  testWidgets('Habit Tracker smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that the title is 'Habit Tracker'.
    expect(find.text('Habit Tracker'), findsOneWidget);

    // Verify that default habits are present.
    expect(find.text('Minum air'), findsOneWidget);
    expect(find.text('Belajar'), findsOneWidget);

    // Tap the '+' icon to open the add habit dialog.
    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();

    // Enter a new habit name.
    await tester.enterText(find.byType(TextField), 'Test Habit');
    await tester.tap(find.text('Simpan'));
    await tester.pumpAndSettle();

    // Verify that the new habit is added to the list.
    expect(find.text('Test Habit'), findsOneWidget);

    // Verify that tapping the delete icon removes a habit.
    // There are multiple delete icons, let's delete the first one.
    await tester.tap(find.byIcon(Icons.delete).first);
    await tester.pumpAndSettle();

    // Verify 'Minum air' is gone (it was the first one).
    expect(find.text('Minum air'), findsNothing);
  });
}
