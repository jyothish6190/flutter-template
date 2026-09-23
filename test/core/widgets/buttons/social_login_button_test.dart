import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_clean_architecture_template/core/widgets/buttons/social_login_button.dart';

void main() {
  testWidgets('SocialLoginButton renders the provider label', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SocialLoginButton(
            type: SocialType.google,
            onPressed: () {},
          ),
        ),
      ),
    );

    expect(find.text('Sign in with Google'), findsOneWidget);
  });
}
