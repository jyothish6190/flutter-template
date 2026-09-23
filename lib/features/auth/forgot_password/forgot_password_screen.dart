import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'widgets/forgot_password_presenter.dart';

/// Container: handles "send reset link" action (external side effect).
class ForgotPasswordScreen extends ConsumerStatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  ConsumerState<ForgotPasswordScreen> createState() =>
      _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends ConsumerState<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormBuilderState>();

  @override
  Widget build(BuildContext context) {
    return ForgotPasswordPresenter(
      formKey: _formKey,
      onSendResetLink: (_) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Link sent!')),
        );
      },
    );
  }
}
