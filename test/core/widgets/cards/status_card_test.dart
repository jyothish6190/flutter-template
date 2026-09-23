import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_clean_architecture_template/core/widgets/cards/status_card.dart';

void main() {
  testWidgets('StatusCard shows the active state', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(body: StatusCard(isCompleted: false)),
      ),
    );

    expect(find.text('Active'), findsOneWidget);
  });
}
