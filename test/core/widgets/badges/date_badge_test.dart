import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_clean_architecture_template/core/widgets/badges/date_badge.dart';

void main() {
  testWidgets('DateBadge renders the date', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(body: DateBadge(date: DateTime(2026, 1, 2))),
      ),
    );

    expect(find.byType(DateBadge), findsOneWidget);
    expect(find.textContaining('2026'), findsOneWidget);
  });
}
