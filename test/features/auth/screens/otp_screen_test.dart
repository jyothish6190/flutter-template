import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_clean_architecture_template/features/auth/otp/otp_screen.dart';

void main() {
  testWidgets('OtpScreen displays the form', (tester) async {
    await tester.pumpWidget(
      const ProviderScope(child: MaterialApp(home: OtpScreen())),
    );

    expect(find.text('Verification'), findsOneWidget);
    expect(find.text('Verify'), findsOneWidget);
  });
}
