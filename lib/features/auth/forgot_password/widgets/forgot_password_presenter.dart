import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../core/widgets/widgets.dart';

/// Presenter: receives data and events; renders UI and sends events back.
class ForgotPasswordPresenter extends StatelessWidget {
  const ForgotPasswordPresenter({
    super.key,
    required this.formKey,
    required this.onSendResetLink,
  });

  final GlobalKey<FormBuilderState> formKey;

  final void Function(String email) onSendResetLink;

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
              BodyText(
                'Enter your email to receive a password reset link.',
                color: AppColors.textMuted,
              ),
              const SizedBox(height: AppSpacing.xl),
              FormBuilder(
                key: formKey,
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
                  if (formKey.currentState?.saveAndValidate() ?? false) {
                    final email =
                        formKey.currentState!.value['email'] as String;
                    onSendResetLink(email);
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
