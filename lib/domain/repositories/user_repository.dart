import '../entities/user.dart';

abstract class UserRepository {
  Future<User?> getUserById(String userId);
  Future<User> login(String email, String password);
  Future<User> createUser(User user);
  Future<void> updateUser(User user);
  Future<void> deleteUser(String userId);
  Future<List<User>> getTopUsers({int limit = 100});
}
