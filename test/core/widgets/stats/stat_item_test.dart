import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_clean_architecture_template/core/widgets/stats/stat_item.dart';

void main() {
  testWidgets('StatItem shows the value and label', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(body: StatItem(label: 'Tasks', value: '12')),
      ),
    );

    expect(find.text('12'), findsOneWidget);
    expect(find.text('Tasks'), findsOneWidget);
  });
}
