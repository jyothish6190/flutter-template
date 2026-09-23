import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_clean_architecture_template/core/widgets/inputs/date_picker_field.dart';

void main() {
  testWidgets('DatePickerField shows the empty label', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: DatePickerField(
            selectedDate: null,
            onDateSelected: (_) {},
            noDateLabel: 'No date',
          ),
        ),
      ),
    );

    expect(find.text('No date'), findsOneWidget);
  });
}
