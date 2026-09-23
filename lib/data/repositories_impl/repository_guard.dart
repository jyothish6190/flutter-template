import '../../core/error/failures.dart';
import '../../core/error/result.dart';
import '../../core/network/network_exception_handler.dart';

/// Runs [action] and returns [Err] instead of throwing.
Future<Result<T, Failure>> guard<T>(Future<T> Function() action) async {
  try {
    return Success(await action());
  } catch (error) {
    if (error is Failure) return Err(error);
    return Err(NetworkExceptionHandler.handle(error));
  }
}

Future<Result<Unit, Failure>> guardUnit(Future<void> Function() action) {
  return guard(() async {
    await action();
    return unit;
  });
}
