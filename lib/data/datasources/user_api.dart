import '../models/user_model.dart';

/// Abstract API for remote user data. Implementations can be REST, mock, etc.
abstract class UserApi {
  Future<List<UserModel>> fetchUsers({int limit = 10});
  Future<UserModel?> fetchUserById(String userId);
  Future<UserModel> createUser(UserModel user);
  Future<UserModel> updateUser(UserModel user);
  Future<void> deleteUser(String userId);
}
