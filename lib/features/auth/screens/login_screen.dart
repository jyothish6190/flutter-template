import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/design_system/design_system.dart';
import '../../../core/widgets/widgets.dart';
import '../../../core/router/app_router.dart';
import '../../../core/router/auth_routes.dart';
import '../providers/auth_provider.dart';

class LoginScreen extends ConsumerWidget {
  const LoginScreen({super.key});

  static final _formKey = GlobalKey<FormBuilderState>();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);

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
                color: Colors.grey, 
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSpacing.xl * 2),
              
              FormBuilder(
                key: _formKey,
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
                  onPressed: () => context.pushNamed(AuthRoutes.forgotPassword),
                  child: const Text('Forgot Password?'),
                ),
              ),
              
              const SizedBox(height: AppSpacing.lg),
              
              if (authState.errorMessage != null)
                Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.md),
                  child: Text(
                    authState.errorMessage!,
                    style: const TextStyle(color: AppColors.error),
                    textAlign: TextAlign.center,
                  ),
                ),

              AppButton(
                text: 'Sign In',
                isLoading: authState.isLoading,
                onPressed: () {
                  if (_formKey.currentState?.saveAndValidate() ?? false) {
                    final values = _formKey.currentState!.value;
                    // In a real app we'd await the result
                    ref.read(authProvider.notifier).login(
                      values['email'],
                      values['password'],
                    ).then((_) {
                       if (ref.read(authProvider).isAuthenticated) {
                         context.goNamed(RouteNames.tasks);
                       }
                    });
                  }
                },
              ),
              
              const SizedBox(height: AppSpacing.lg),
              const _Divider(),
              const SizedBox(height: AppSpacing.lg),
              
              SocialLoginButton(
                type: SocialType.google,
                onPressed: () {},
              ),
              const SizedBox(height: AppSpacing.sm),
              SocialLoginButton(
                type: SocialType.facebook,
                onPressed: () {},
              ),
              
              const SizedBox(height: AppSpacing.lg),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Don't have an account?"),
                  TextButton(
                    onPressed: () => context.pushNamed(AuthRoutes.signup),
                    style: TextButton.styleFrom(
                      foregroundColor: AppColors.primary,
                      textStyle: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    child: const Text('Sign Up'),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.xl), // Bottom safe padding
            ],
          ),
        ),
      ),
    );
  }
}

class _Divider extends StatelessWidget {
  const _Divider();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Divider(color: Colors.grey.shade300)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
          child: Text('OR', style: TextStyle(color: Colors.grey.shade500)),
        ),
        Expanded(child: Divider(color: Colors.grey.shade300)),
      ],
    );
  }
}
