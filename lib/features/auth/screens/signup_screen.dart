import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:go_router/go_router.dart';
import '../../../core/design_system/design_system.dart';
import '../../../core/widgets/widgets.dart';
import '../../../core/router/app_router.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  static final _formKey = GlobalKey<FormBuilderState>();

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
              Text(
                'Create Account',
                style: AppTypography.headline1.copyWith(color: AppColors.primary),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                'Fill in the details below',
                style: AppTypography.body1.copyWith(color: Colors.grey),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSpacing.xl * 2),
              
              FormBuilder(
                key: _formKey,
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
                         if (val != _formKey.currentState?.fields['password']?.value) {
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
                  if (_formKey.currentState?.saveAndValidate() ?? false) {
                    // Call signup logic
                    context.goNamed(RouteNames.home);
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
