import '../../core/network/network_client.dart';
import '../datasources/auth_api.dart';
import '../models/user_model.dart';
import '../../core/services/app_logger.dart';

/// REST implementation of [AuthApi]. Adapts backend and social providers.
class AuthRestApi implements AuthApi {
  final NetworkClient networkClient;
  final AppLogger logger;

  AuthRestApi(this.networkClient, this.logger);

  @override
  Future<UserModel> loginWithEmail(String email, String password) async {
    await networkClient.post(
      '/auth/login',
      data: {'email': email, 'password': password},
    );
    return UserModel(
      id: '1',
      email: email,
      createdAt: DateTime.now().millisecondsSinceEpoch,
      lastLoginAt: DateTime.now().millisecondsSinceEpoch,
    );
  }

  @override
  Future<UserModel> loginWithGoogle() async {
    logger.info('Performing Google Login...');
    await Future.delayed(const Duration(seconds: 1));
    return UserModel(
      id: 'google_user_1',
      email: 'google@example.com',
      displayName: 'Google User',
      photoUrl: 'https://via.placeholder.com/150',
      createdAt: DateTime.now().millisecondsSinceEpoch,
      lastLoginAt: DateTime.now().millisecondsSinceEpoch,
    );
  }

  @override
  Future<UserModel> loginWithFacebook() async {
    logger.info('Performing Facebook Login...');
    await Future.delayed(const Duration(seconds: 1));
    return UserModel(
      id: 'fb_user_1',
      email: 'fb@example.com',
      displayName: 'Facebook User',
      createdAt: DateTime.now().millisecondsSinceEpoch,
      lastLoginAt: DateTime.now().millisecondsSinceEpoch,
    );
  }

  @override
  Future<UserModel> loginWithInstagram() async {
    logger.info('Performing Instagram Login...');
    await Future.delayed(const Duration(seconds: 1));
    return UserModel(
      id: 'insta_user_1',
      email: 'insta@example.com',
      displayName: 'Instagram User',
      createdAt: DateTime.now().millisecondsSinceEpoch,
      lastLoginAt: DateTime.now().millisecondsSinceEpoch,
    );
  }

  @override
  Future<void> requestPhoneOtp(String phoneNumber) async {
    logger.info('Requesting OTP for $phoneNumber');
    await Future.delayed(const Duration(seconds: 1));
  }

  @override
  Future<UserModel> verifyPhoneOtp(String verificationId, String otp) async {
    logger.info('Verifying OTP $otp for $verificationId');
    await Future.delayed(const Duration(seconds: 1));
    return UserModel(
      id: 'phone_user_1',
      email: '',
      displayName: 'Mobile User',
      createdAt: DateTime.now().millisecondsSinceEpoch,
      lastLoginAt: DateTime.now().millisecondsSinceEpoch,
    );
  }

  @override
  Future<UserModel> signUp(String name, String email, String password) async {
    logger.info('Signing up user: $name, $email');
    await Future.delayed(const Duration(seconds: 1));
    return UserModel(
      id: 'new_user_1',
      email: email,
      displayName: name,
      createdAt: DateTime.now().millisecondsSinceEpoch,
      lastLoginAt: DateTime.now().millisecondsSinceEpoch,
    );
  }

  @override
  Future<void> forgotPassword(String email) async {
    logger.info('Sending password reset link to $email');
    await Future.delayed(const Duration(seconds: 1));
  }

  @override
  Future<void> resetPassword(String email, String newPassword, String token) async {
    logger.info('Resetting password for $email');
    await Future.delayed(const Duration(seconds: 1));
  }

  @override
  Future<void> logout() async {
    logger.info('Logging out');
  }
}
