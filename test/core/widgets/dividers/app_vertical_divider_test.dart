import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_clean_architecture_template/core/widgets/dividers/app_vertical_divider.dart';

void main() {
  testWidgets('AppVerticalDivider renders', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: AppVerticalDivider())),
    );

    expect(find.byType(AppVerticalDivider), findsOneWidget);
  });
}
