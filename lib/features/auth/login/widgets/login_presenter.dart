import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../core/widgets/widgets.dart';
import 'login_view_data.dart';

/// Presenter: receives data and events; renders UI and sends events back.
class LoginPresenter extends StatelessWidget {
  const LoginPresenter({
    super.key,
    required this.formKey,
    required this.data,
    required this.onLogin,
    required this.onForgotPassword,
    required this.onSignUp,
    required this.onSocialLogin,
  });

  final GlobalKey<FormBuilderState> formKey;

  final LoginViewData data;
  final Future<void> Function(String email, String password) onLogin;
  final VoidCallback onForgotPassword;
  final VoidCallback onSignUp;
  final void Function(SocialType type) onSocialLogin;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: AppSpacing.xl),
              const H1(
                'Welcome Back',
                color: AppColors.primary,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSpacing.sm),
              const BodyText(
                'Sign in to your account',
                color: AppColors.textMuted,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSpacing.xl * 2),
              FormBuilder(
                key: formKey,
                child: Column(
                  children: [
                    AppTextField(
                      name: 'email',
                      label: 'Email',
                      hint: 'Enter your email',
                      keyboardType: TextInputType.emailAddress,
                      validator: FormBuilderValidators.compose([
                        FormBuilderValidators.required(),
                        FormBuilderValidators.email(),
                      ]),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    AppTextField(
                      name: 'password',
                      label: 'Password',
                      hint: 'Enter your password',
                      obscureText: true,
                      validator: FormBuilderValidators.required(),
                    ),
                  ],
                ),
              ),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: onForgotPassword,
                  child: const Text('Forgot Password?'),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              if (data.errorMessage != null)
                Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.md),
                  child: Text(
                    data.errorMessage!,
                    style: const TextStyle(color: AppColors.error),
                    textAlign: TextAlign.center,
                  ),
                ),
              AppButton(
                text: 'Sign In',
                isLoading: data.isLoading,
                onPressed: () {
                  if (formKey.currentState?.saveAndValidate() ?? false) {
                    final values = formKey.currentState!.value;
                    onLogin(
                      values['email'] as String,
                      values['password'] as String,
                    );
                  }
                },
              ),
              const SizedBox(height: AppSpacing.lg),
              const OrDivider(),
              const SizedBox(height: AppSpacing.lg),
              SocialLoginButton(
                type: SocialType.google,
                onPressed: () => onSocialLogin(SocialType.google),
              ),
              const SizedBox(height: AppSpacing.sm),
              SocialLoginButton(
                type: SocialType.facebook,
                onPressed: () => onSocialLogin(SocialType.facebook),
              ),
              const SizedBox(height: AppSpacing.lg),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Don't have an account?"),
                  TextButton(
                    onPressed: onSignUp,
                    style: TextButton.styleFrom(
                      foregroundColor: AppColors.primary,
                      textStyle: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    child: const Text('Sign Up'),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.xl),
            ],
          ),
        ),
      ),
    );
  }
}
