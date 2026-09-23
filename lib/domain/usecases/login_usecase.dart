import '../../core/error/failures.dart';
import '../../core/error/result.dart';
import '../entities/user.dart';
import '../repositories/user_repository.dart';
import 'usecase.dart';

class LoginParams {
  final String email;
  final String password;
  LoginParams(this.email, this.password);
}

class LoginUseCase implements UseCase<User, LoginParams> {
  final UserRepository repository;

  LoginUseCase(this.repository);

  @override
  Future<Result<User, Failure>> call(LoginParams params) {
    return repository.login(params.email, params.password);
  }
}
