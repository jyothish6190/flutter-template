import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import '../../../core/design_system/design_system.dart';
import '../../../core/widgets/widgets.dart';

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  static final _formKey = GlobalKey<FormBuilderState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Forgot Password',
                style: AppTypography.headline1.copyWith(color: AppColors.primary),
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                'Enter your email to receive a password reset link.',
                style: AppTypography.body1.copyWith(color: Colors.grey),
              ),
              const SizedBox(height: AppSpacing.xl),
              
              FormBuilder(
                key: _formKey,
                child: AppTextField(
                  name: 'email',
                  label: 'Email',
                  hint: 'Enter your email',
                  keyboardType: TextInputType.emailAddress,
                  validator: FormBuilderValidators.compose([
                    FormBuilderValidators.required(),
                    FormBuilderValidators.email(),
                  ]),
                ),
              ),
              
              const SizedBox(height: AppSpacing.xl),
              
              AppButton(
                text: 'Send Reset Link',
                onPressed: () {
                  if (_formKey.currentState?.saveAndValidate() ?? false) {
                    // Call forgot password logic
                    ScaffoldMessenger.of(context).showSnackBar(
                       const SnackBar(content: Text('Link sent!')),
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
