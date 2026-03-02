import 'package:flutter/material.dart';
import '../../features/auth/signup/signup_screen.dart';
import '../../features/auth/forgot_password/forgot_password_screen.dart';
import '../../features/auth/otp/otp_screen.dart';

// Extension to partial file, merging into main router
class AuthRoutes {
  static const String signup = 'signup';
  static const String forgotPassword = 'forgot_password';
  static const String verifyOtp = 'verify_otp';
}
