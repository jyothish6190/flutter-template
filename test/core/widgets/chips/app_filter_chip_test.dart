import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_clean_architecture_template/core/widgets/chips/app_filter_chip.dart';

void main() {
  testWidgets('AppFilterChip calls onSelected', (tester) async {
    var selected = false;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: AppFilterChip(
            label: 'All',
            isSelected: false,
            onSelected: () => selected = true,
          ),
        ),
      ),
    );

    await tester.tap(find.text('All'));
    expect(selected, isTrue);
  });
}
