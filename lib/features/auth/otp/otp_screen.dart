import 'package:flutter/material.dart';
import 'widgets/otp_presenter.dart';

/// Container: handles verify OTP action (external side effect).
class OtpScreen extends StatelessWidget {
  const OtpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return OtpPresenter(
      onVerify: (_) {
        // Call verify logic
      },
    );
  }
}
