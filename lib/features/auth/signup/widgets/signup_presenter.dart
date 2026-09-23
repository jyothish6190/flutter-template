import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../core/widgets/widgets.dart';

/// Presenter: receives data and events; renders UI and sends events back.
class SignUpPresenter extends StatelessWidget {
  const SignUpPresenter({
    super.key,
    required this.formKey,
    required this.onSignUp,
  });

  final GlobalKey<FormBuilderState> formKey;

  final void Function(
    String name,
    String email,
    String password,
    String confirmPassword,
  ) onSignUp;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const H1(
                'Create Account',
                color: AppColors.primary,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSpacing.sm),
              const BodyText(
                'Fill in the details below',
                color: AppColors.textMuted,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSpacing.xl * 2),
              FormBuilder(
                key: formKey,
                child: Column(
                  children: [
                    AppTextField(
                      name: 'name',
                      label: 'Full Name',
                      hint: 'John Doe',
                      validator: FormBuilderValidators.required(),
                    ),
                    const SizedBox(height: AppSpacing.md),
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
                      hint: 'Create a password',
                      obscureText: true,
                      validator: FormBuilderValidators.compose([
                        FormBuilderValidators.required(),
                        FormBuilderValidators.minLength(8),
                      ]),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    AppTextField(
                      name: 'confirm_password',
                      label: 'Confirm Password',
                      hint: 'Repeat password',
                      obscureText: true,
                      validator: (val) {
                        if (val !=
                            formKey.currentState?.fields['password']?.value) {
                          return 'Passwords do not match';
                        }
                        return null;
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              AppButton(
                text: 'Sign Up',
                onPressed: () {
                  if (formKey.currentState?.saveAndValidate() ?? false) {
                    final v = formKey.currentState!.value;
                    onSignUp(
                      v['name'] as String,
                      v['email'] as String,
                      v['password'] as String,
                      v['confirm_password'] as String,
                    );
                  }
                },
              ),
              const SizedBox(height: AppSpacing.xl),
            ],
          ),
        ),
      ),
    );
  }
}
