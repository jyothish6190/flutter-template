import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/router/app_router.dart';
import 'widgets/signup_presenter.dart';

/// Container: handles signup action and navigation.
class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SignUpPresenter(
      onSignUp: (name, email, password, _) {
        context.goNamed(RouteNames.tasks);
      },
    );
  }
}
