import '../../core/error/failures.dart';
import '../../core/error/result.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/user_repository.dart';
import '../datasources/user_api.dart';
import '../models/user_model.dart';
import 'repository_guard.dart';

class UserRepositoryImpl implements UserRepository {
  final UserApi userApi;

  UserRepositoryImpl(this.userApi);

  @override
  Future<Result<User?, Failure>> getUserById(String userId) {
    return guard(() async {
      final model = await userApi.fetchUserById(userId);
      return model?.toEntity();
    });
  }

  @override
  Future<Result<User, Failure>> login(String email, String password) async {
    await Future.delayed(const Duration(milliseconds: 500));
    if (password == 'fail') {
      return const Err(ServerFailure('Invalid credentials'));
    }
    return Success(
      User(
        id: '1',
        email: email,
        createdAt: DateTime.now().millisecondsSinceEpoch,
        lastLoginAt: DateTime.now().millisecondsSinceEpoch,
      ),
    );
  }

  @override
  Future<Result<User, Failure>> createUser(User user) {
    return guard(() async {
      final created = await userApi.createUser(UserModel.fromEntity(user));
      return created.toEntity();
    });
  }

  @override
  Future<Result<Unit, Failure>> updateUser(User user) {
    return guardUnit(() => userApi.updateUser(UserModel.fromEntity(user)));
  }

  @override
  Future<Result<Unit, Failure>> deleteUser(String userId) {
    return guardUnit(() => userApi.deleteUser(userId));
  }

  @override
  Future<Result<List<User>, Failure>> getTopUsers({int limit = 100}) {
    return guard(() async {
      final models = await userApi.fetchUsers(limit: limit);
      return models.map((model) => model.toEntity()).toList();
    });
  }
}
