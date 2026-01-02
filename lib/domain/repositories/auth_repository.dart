import '../entities/user.dart';

abstract class AuthRepository {
  Future<User> loginWithEmail(String email, String password);
  Future<User> loginWithGoogle();
  Future<User> loginWithFacebook();
  Future<User> loginWithInstagram();
  Future<void> requestPhoneOtp(String phoneNumber);
  Future<User> verifyPhoneOtp(String verificationId, String otp);
  Future<User> signUp(String name, String email, String password);
  Future<void> forgotPassword(String email);
  Future<void> resetPassword(String email, String newPassword, String token);
  Future<void> logout();
}
