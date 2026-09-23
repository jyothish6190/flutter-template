import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../core/widgets/widgets.dart';

/// Presenter: receives data and events; renders UI and sends events back.
class OtpPresenter extends StatelessWidget {
  const OtpPresenter({
    super.key,
    required this.formKey,
    required this.onVerify,
  });

  final GlobalKey<FormBuilderState> formKey;

  final void Function(String otp) onVerify;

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
              H1('Verification', color: AppColors.primary),
              const SizedBox(height: AppSpacing.sm),
              BodyText(
                'Enter the code sent to your number.',
                color: AppColors.textMuted,
              ),
              const SizedBox(height: AppSpacing.xl),
              FormBuilder(
                key: formKey,
                child: AppTextField(
                  name: 'otp',
                  label: 'OTP Code',
                  hint: '123456',
                  keyboardType: TextInputType.number,
                  validator: FormBuilderValidators.compose([
                    FormBuilderValidators.required(),
                    FormBuilderValidators.numeric(),
                    FormBuilderValidators.minLength(6),
                    FormBuilderValidators.maxLength(6),
                  ]),
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              AppButton(
                text: 'Verify',
                onPressed: () {
                  if (formKey.currentState?.saveAndValidate() ?? false) {
                    final otp =
                        formKey.currentState!.value['otp'] as String;
                    onVerify(otp);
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
