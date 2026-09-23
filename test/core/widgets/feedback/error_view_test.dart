import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_clean_architecture_template/core/widgets/feedback/error_view.dart';

void main() {
  testWidgets('ErrorView shows the message and retry action', (tester) async {
    var retried = false;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ErrorView(
            title: 'Oops',
            message: 'Something failed',
            onRetry: () => retried = true,
          ),
        ),
      ),
    );

    expect(find.text('Something failed'), findsOneWidget);
    await tester.tap(find.text('Retry'));
    expect(retried, isTrue);
  });
}
