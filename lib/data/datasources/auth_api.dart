import '../models/user_model.dart';

/// Abstract API for remote auth. Implementations can be REST, OAuth, mock, etc.
abstract class AuthApi {
  Future<UserModel> loginWithEmail(String email, String password);
  Future<UserModel> loginWithGoogle();
  Future<UserModel> loginWithFacebook();
  Future<UserModel> loginWithInstagram();
  Future<void> requestPhoneOtp(String phoneNumber);
  Future<UserModel> verifyPhoneOtp(String verificationId, String otp);
  Future<UserModel> signUp(String name, String email, String password);
  Future<void> forgotPassword(String email);
  Future<void> resetPassword(String email, String newPassword, String token);
  Future<void> logout();
}
