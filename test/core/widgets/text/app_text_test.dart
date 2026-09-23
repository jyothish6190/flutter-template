import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_clean_architecture_template/core/widgets/text/app_text.dart';

void main() {
  testWidgets('H1 renders its text', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: H1('Title'))),
    );

    expect(find.text('Title'), findsOneWidget);
  });
}
