/// Records failures and uncaught errors. Console in local builds, Crashlytics
/// when Firebase is enabled for the flavor.
abstract class CrashReporter {
  Future<void> recordError(
    Object error,
    StackTrace? stack, {
    String? reason,
    bool fatal = false,
  });

  Future<void> log(String message);
}

class LoggingCrashReporter implements CrashReporter {
  LoggingCrashReporter({this.onRecord});

  final void Function(Object error, {String? reason, bool fatal})? onRecord;

  @override
  Future<void> recordError(
    Object error,
    StackTrace? stack, {
    String? reason,
    bool fatal = false,
  }) async {
    onRecord?.call(error, reason: reason, fatal: fatal);
    // ignore: avoid_print
    print(
      '${fatal ? 'FATAL' : 'ERROR'}: ${reason ?? error.runtimeType}: $error',
    );
  }

  @override
  Future<void> log(String message) async {
    // ignore: avoid_print
    print('LOG: $message');
  }
}
