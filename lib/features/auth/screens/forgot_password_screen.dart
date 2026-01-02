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
              H1('Forgot Password', color: AppColors.primary),
              const SizedBox(height: AppSpacing.sm),
              BodyText('Enter your email to receive a password reset link.', color: Colors.grey),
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
