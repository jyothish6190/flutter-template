import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/router/auth_routes.dart';
import '../providers/auth_provider.dart';
import 'widgets/login_presenter.dart';
import 'widgets/login_view_data.dart';

/// Container: handles auth state, login action, navigation.
class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormBuilderState>();

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);

    return LoginPresenter(
      formKey: _formKey,
      data: LoginViewData(
        isLoading: authState.isLoading,
        errorMessage: authState.errorMessage,
      ),
      onLogin: (email, password) async {
        await ref.read(authProvider.notifier).login(email, password);
        if (context.mounted && ref.read(authProvider).isAuthenticated) {
          context.goNamed(RouteNames.tasks);
        }
      },
      onForgotPassword: () => context.pushNamed(AuthRoutes.forgotPassword),
      onSignUp: () => context.pushNamed(AuthRoutes.signup),
      onSocialLogin: (_) {},
    );
  }
}
