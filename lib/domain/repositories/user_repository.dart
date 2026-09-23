import '../../core/error/failures.dart';
import '../../core/error/result.dart';
import '../entities/user.dart';

abstract class UserRepository {
  Future<Result<User?, Failure>> getUserById(String userId);
  Future<Result<User, Failure>> login(String email, String password);
  Future<Result<User, Failure>> createUser(User user);
  Future<Result<Unit, Failure>> updateUser(User user);
  Future<Result<Unit, Failure>> deleteUser(String userId);
  Future<Result<List<User>, Failure>> getTopUsers({int limit = 100});
}
