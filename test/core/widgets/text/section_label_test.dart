import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_clean_architecture_template/core/widgets/text/section_label.dart';

void main() {
  testWidgets('SectionLabel uppercases its text', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: SectionLabel('title'))),
    );

    expect(find.text('TITLE'), findsOneWidget);
  });
}
