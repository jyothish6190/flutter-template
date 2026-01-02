import '../entities/user.dart';
import '../repositories/user_repository.dart';
import 'usecase.dart';

class GetUserUseCase implements UseCase<User?, String> {
  final UserRepository repository;

  GetUserUseCase(this.repository);

  @override
  Future<User?> call(String userId) async {
    return await repository.getUserById(userId);
  }
}
