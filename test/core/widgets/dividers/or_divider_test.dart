import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_clean_architecture_template/core/widgets/dividers/or_divider.dart';

void main() {
  testWidgets('OrDivider shows its label', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: OrDivider())),
    );

    expect(find.text('OR'), findsOneWidget);
  });
}
