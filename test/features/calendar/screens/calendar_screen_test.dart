import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_clean_architecture_template/features/calendar/calendar_screen.dart';

void main() {
  testWidgets('CalendarScreen displays the calendar', (tester) async {
    await tester.pumpWidget(
      const ProviderScope(child: MaterialApp(home: CalendarScreen())),
    );

    expect(find.text('Calendar'), findsOneWidget);
  });
}
