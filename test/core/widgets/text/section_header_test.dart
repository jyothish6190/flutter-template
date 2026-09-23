import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_clean_architecture_template/core/widgets/text/section_header.dart';

void main() {
  testWidgets('SectionHeader uppercases its title', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: SectionHeader(title: 'General'))),
    );

    expect(find.text('GENERAL'), findsOneWidget);
  });
}
