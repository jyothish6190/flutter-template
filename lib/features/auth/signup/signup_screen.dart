import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/providers/core_providers.dart';
import '../../../../core/router/app_router.dart';
import 'widgets/signup_presenter.dart';

/// Container: handles signup action and navigation.
class SignUpScreen extends ConsumerStatefulWidget {
  const SignUpScreen({super.key});

  @override
  ConsumerState<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends ConsumerState<SignUpScreen> {
  final _formKey = GlobalKey<FormBuilderState>();

  @override
  Widget build(BuildContext context) {
    return SignUpPresenter(
      formKey: _formKey,
      onSignUp: (_, _, _, _) {
        unawaited(ref.read(analyticsProvider).logSignUp());
        context.goNamed(RouteNames.tasks);
      },
    );
  }
}
