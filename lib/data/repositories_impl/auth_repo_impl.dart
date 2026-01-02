import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_ds.dart';
import '../../core/network/network_exception_handler.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepositoryImpl(this.remoteDataSource);

  @override
  Future<User> loginWithEmail(String email, String password) async {
    try {
      final model = await remoteDataSource.loginWithEmail(email, password);
      return model.toEntity();
    } catch (e) {
      throw NetworkExceptionHandler.handle(e);
    }
  }

  @override
  Future<User> loginWithGoogle() async {
    try {
      final model = await remoteDataSource.loginWithGoogle();
      return model.toEntity();
    } catch (e) {
      throw NetworkExceptionHandler.handle(e);
    }
  }

  @override
  Future<User> loginWithFacebook() async {
    try {
      final model = await remoteDataSource.loginWithFacebook();
      return model.toEntity();
    } catch (e) {
      throw NetworkExceptionHandler.handle(e);
    }
  }

  @override
  Future<User> loginWithInstagram() async {
    try {
      final model = await remoteDataSource.loginWithInstagram();
      return model.toEntity();
    } catch (e) {
      throw NetworkExceptionHandler.handle(e);
    }
  }

  @override
  Future<void> requestPhoneOtp(String phoneNumber) async {
    try {
      await remoteDataSource.requestPhoneOtp(phoneNumber);
    } catch (e) {
      throw NetworkExceptionHandler.handle(e);
    }
  }

  @override
  Future<User> verifyPhoneOtp(String verificationId, String otp) async {
    try {
      final model = await remoteDataSource.verifyPhoneOtp(verificationId, otp);
      return model.toEntity();
    } catch (e) {
      throw NetworkExceptionHandler.handle(e);
    }
  }

  @override
  Future<User> signUp(String name, String email, String password) async {
    try {
      final model = await remoteDataSource.signUp(name, email, password);
      return model.toEntity();
    } catch (e) {
      throw NetworkExceptionHandler.handle(e);
    }
  }

  @override
  Future<void> forgotPassword(String email) async {
    try {
      await remoteDataSource.forgotPassword(email);
    } catch (e) {
      throw NetworkExceptionHandler.handle(e);
    }
  }

  @override
  Future<void> resetPassword(String email, String newPassword, String token) async {
    try {
      await remoteDataSource.resetPassword(email, newPassword, token);
    } catch (e) {
      throw NetworkExceptionHandler.handle(e);
    }
  }

  @override
  Future<void> logout() async {
    await remoteDataSource.logout();
  }
}
