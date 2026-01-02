import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import '../../../core/design_system/design_system.dart';
import '../../../core/widgets/widgets.dart';

class OtpScreen extends StatelessWidget {
  const OtpScreen({super.key});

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
                'Verification',
                style: AppTypography.headline1.copyWith(color: AppColors.primary),
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                'Enter the code sent to your number.',
                style: AppTypography.body1.copyWith(color: Colors.grey),
              ),
              const SizedBox(height: AppSpacing.xl),
              
              FormBuilder(
                key: _formKey,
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
                  if (_formKey.currentState?.saveAndValidate() ?? false) {
                    // Call verify logic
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
