import '../../core/error/failures.dart';
import '../../core/error/result.dart';

abstract class UseCase<Type, Params> {
  Future<Result<Type, Failure>> call(Params params);
}

class NoParams {}
