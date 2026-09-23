import '../../core/error/failures.dart';
import '../../core/error/result.dart';
import '../entities/user.dart';

abstract class AuthRepository {
  Future<Result<User, Failure>> loginWithEmail(String email, String password);
  Future<Result<User, Failure>> loginWithGoogle();
  Future<Result<User, Failure>> loginWithFacebook();
  Future<Result<User, Failure>> loginWithInstagram();
  Future<Result<Unit, Failure>> requestPhoneOtp(String phoneNumber);
  Future<Result<User, Failure>> verifyPhoneOtp(
    String verificationId,
    String otp,
  );
  Future<Result<User, Failure>> signUp(
    String name,
    String email,
    String password,
  );
  Future<Result<Unit, Failure>> forgotPassword(String email);
  Future<Result<Unit, Failure>> resetPassword(
    String email,
    String newPassword,
    String token,
  );
  Future<Result<Unit, Failure>> logout();
}
