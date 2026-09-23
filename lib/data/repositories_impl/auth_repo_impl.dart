import '../../core/error/failures.dart';
import '../../core/error/result.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_api.dart';
import 'repository_guard.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthApi authApi;

  AuthRepositoryImpl(this.authApi);

  @override
  Future<Result<User, Failure>> loginWithEmail(String email, String password) {
    return guard(() async {
      final model = await authApi.loginWithEmail(email, password);
      return model.toEntity();
    });
  }

  @override
  Future<Result<User, Failure>> loginWithGoogle() {
    return guard(() async {
      final model = await authApi.loginWithGoogle();
      return model.toEntity();
    });
  }

  @override
  Future<Result<User, Failure>> loginWithFacebook() {
    return guard(() async {
      final model = await authApi.loginWithFacebook();
      return model.toEntity();
    });
  }

  @override
  Future<Result<User, Failure>> loginWithInstagram() {
    return guard(() async {
      final model = await authApi.loginWithInstagram();
      return model.toEntity();
    });
  }

  @override
  Future<Result<Unit, Failure>> requestPhoneOtp(String phoneNumber) {
    return guardUnit(() => authApi.requestPhoneOtp(phoneNumber));
  }

  @override
  Future<Result<User, Failure>> verifyPhoneOtp(
    String verificationId,
    String otp,
  ) {
    return guard(() async {
      final model = await authApi.verifyPhoneOtp(verificationId, otp);
      return model.toEntity();
    });
  }

  @override
  Future<Result<User, Failure>> signUp(
    String name,
    String email,
    String password,
  ) {
    return guard(() async {
      final model = await authApi.signUp(name, email, password);
      return model.toEntity();
    });
  }

  @override
  Future<Result<Unit, Failure>> forgotPassword(String email) {
    return guardUnit(() => authApi.forgotPassword(email));
  }

  @override
  Future<Result<Unit, Failure>> resetPassword(
    String email,
    String newPassword,
    String token,
  ) {
    return guardUnit(() => authApi.resetPassword(email, newPassword, token));
  }

  @override
  Future<Result<Unit, Failure>> logout() {
    return guardUnit(() => authApi.logout());
  }
}
