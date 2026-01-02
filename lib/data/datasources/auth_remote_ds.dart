import '../../core/network/network_client.dart';
import '../models/user_model.dart';
import '../../core/services/logger_service.dart';

class AuthRemoteDataSource {
  final NetworkClient networkClient;
  final LoggerService logger;

  AuthRemoteDataSource(this.networkClient, this.logger);

  Future<UserModel> loginWithEmail(String email, String password) async {
    // Basic implementation using the generic request
    final response = await networkClient.post(
      '/auth/login',
      data: {'email': email, 'password': password},
    );
    // Determine how to map response.
    // For jsonplaceholder, we mock it:
    return UserModel(
      id: '1', 
      email: email, 
      createdAt: DateTime.now().millisecondsSinceEpoch,
      lastLoginAt: DateTime.now().millisecondsSinceEpoch,
    );
  }

  Future<UserModel> loginWithGoogle() async {
    // In a real app:
    // 1. Trigger Google Sign In (Native)
    // 2. Get Access Token
    // 3. Send Token to Backend
    logger.info('Performing Google Login...');
    await Future.delayed(const Duration(seconds: 1)); // Simulate delay
    
    // Mock response
    return UserModel(
      id: 'google_user_1',
      email: 'google@example.com',
      displayName: 'Google User',
      photoUrl: 'https://via.placeholder.com/150',
      createdAt: DateTime.now().millisecondsSinceEpoch,
      lastLoginAt: DateTime.now().millisecondsSinceEpoch,
    );
  }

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

  Future<void> requestPhoneOtp(String phoneNumber) async {
    logger.info('Requesting OTP for $phoneNumber');
    // POST /auth/phone/otp
    // await networkClient.post('/auth/phone/otp', data: {'phone': phoneNumber});
    await Future.delayed(const Duration(seconds: 1));
  }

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

  Future<void> forgotPassword(String email) async {
    logger.info('Sending password reset link to $email');
    await Future.delayed(const Duration(seconds: 1));
  }

  Future<void> resetPassword(String email, String newPassword, String token) async {
    logger.info('Resetting password for $email');
    await Future.delayed(const Duration(seconds: 1));
  }

  Future<void> logout() async {
    logger.info('Logging out');
  }
}
