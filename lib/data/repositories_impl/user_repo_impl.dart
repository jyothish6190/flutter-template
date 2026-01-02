import '../../domain/entities/user.dart';
import '../../domain/repositories/user_repository.dart';
import '../datasources/user_remote_ds.dart';
import '../models/user_model.dart';
import '../../core/network/network_exception_handler.dart';

class UserRepositoryImpl implements UserRepository {
  final UserRemoteDataSource remoteDataSource;

  UserRepositoryImpl(this.remoteDataSource);

  @override
  Future<User?> getUserById(String userId) async {
    try {
      final model = await remoteDataSource.fetchUserById(userId);
      return model?.toEntity();
    } catch (e) {
      throw NetworkExceptionHandler.handle(e);
    }
  }

  @override
  Future<User> login(String email, String password) async {
    // Mock implementation
    await Future.delayed(const Duration(milliseconds: 500));
    if (password == 'fail') {
      throw Exception('Invalid credentials');
    }
    return User(
      id: '1',
      email: email,
      createdAt: DateTime.now().millisecondsSinceEpoch,
      lastLoginAt: DateTime.now().millisecondsSinceEpoch,
    );
  }

  @override
  Future<User> createUser(User user) async {
    final model = UserModel.fromEntity(user);
    final created = await remoteDataSource.createUser(model);
    return created.toEntity();
  }

  @override
  Future<void> updateUser(User user) async {
    try {
      final model = UserModel.fromEntity(user);
      await remoteDataSource.updateUser(model);
    } catch (e) {
      throw NetworkExceptionHandler.handle(e);
    }
  }

  @override
  Future<void> deleteUser(String userId) async {
    try {
      await remoteDataSource.deleteUser(userId);
    } catch (e) {
      throw NetworkExceptionHandler.handle(e);
    }
  }

  @override
  Future<List<User>> getTopUsers({int limit = 100}) async {
    try {
      final models = await remoteDataSource.fetchUsers(limit: limit);
      return models.map((e) => e.toEntity()).toList();
    } catch (e) {
      throw NetworkExceptionHandler.handle(e);
    }
  }
}
