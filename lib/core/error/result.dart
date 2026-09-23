import 'failures.dart';

/// Value returned by repository and use-case methods that succeed with no payload.
final class Unit {
  const Unit();
}

const unit = Unit();

/// Success or a typed [Failure]. Callers match on [Success] and [Err].
sealed class Result<T, E> {
  const Result();
}

final class Success<T, E> extends Result<T, E> {
  const Success(this.value);
  final T value;
}

final class Err<T, E> extends Result<T, E> {
  const Err(this.error);
  final E error;
}

typedef AppResult<T> = Result<T, Failure>;
