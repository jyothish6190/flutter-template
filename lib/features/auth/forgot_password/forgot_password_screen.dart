import 'package:flutter/material.dart';
import 'widgets/forgot_password_presenter.dart';

/// Container: handles "send reset link" action (external side effect).
class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ForgotPasswordPresenter(
      onSendResetLink: (email) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Link sent!')),
        );
      },
    );
  }
}
