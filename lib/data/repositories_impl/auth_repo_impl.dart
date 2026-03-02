import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_api.dart';
import '../../core/network/network_exception_handler.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthApi authApi;

  AuthRepositoryImpl(this.authApi);

  @override
  Future<User> loginWithEmail(String email, String password) async {
    try {
      final model = await authApi.loginWithEmail(email, password);
      return model.toEntity();
    } catch (e) {
      throw NetworkExceptionHandler.handle(e);
    }
  }

  @override
  Future<User> loginWithGoogle() async {
    try {
      final model = await authApi.loginWithGoogle();
      return model.toEntity();
    } catch (e) {
      throw NetworkExceptionHandler.handle(e);
    }
  }

  @override
  Future<User> loginWithFacebook() async {
    try {
      final model = await authApi.loginWithFacebook();
      return model.toEntity();
    } catch (e) {
      throw NetworkExceptionHandler.handle(e);
    }
  }

  @override
  Future<User> loginWithInstagram() async {
    try {
      final model = await authApi.loginWithInstagram();
      return model.toEntity();
    } catch (e) {
      throw NetworkExceptionHandler.handle(e);
    }
  }

  @override
  Future<void> requestPhoneOtp(String phoneNumber) async {
    try {
      await authApi.requestPhoneOtp(phoneNumber);
    } catch (e) {
      throw NetworkExceptionHandler.handle(e);
    }
  }

  @override
  Future<User> verifyPhoneOtp(String verificationId, String otp) async {
    try {
      final model = await authApi.verifyPhoneOtp(verificationId, otp);
      return model.toEntity();
    } catch (e) {
      throw NetworkExceptionHandler.handle(e);
    }
  }

  @override
  Future<User> signUp(String name, String email, String password) async {
    try {
      final model = await authApi.signUp(name, email, password);
      return model.toEntity();
    } catch (e) {
      throw NetworkExceptionHandler.handle(e);
    }
  }

  @override
  Future<void> forgotPassword(String email) async {
    try {
      await authApi.forgotPassword(email);
    } catch (e) {
      throw NetworkExceptionHandler.handle(e);
    }
  }

  @override
  Future<void> resetPassword(String email, String newPassword, String token) async {
    try {
      await authApi.resetPassword(email, newPassword, token);
    } catch (e) {
      throw NetworkExceptionHandler.handle(e);
    }
  }

  @override
  Future<void> logout() async {
    await authApi.logout();
  }
}
