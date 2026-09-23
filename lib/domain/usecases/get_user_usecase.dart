import '../../core/error/failures.dart';
import '../../core/error/result.dart';
import '../entities/user.dart';
import '../repositories/user_repository.dart';
import 'usecase.dart';

class GetUserUseCase implements UseCase<User?, String> {
  final UserRepository repository;

  GetUserUseCase(this.repository);

  @override
  Future<Result<User?, Failure>> call(String userId) {
    return repository.getUserById(userId);
  }
}
