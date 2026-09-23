import 'package:firebase_crashlytics/firebase_crashlytics.dart';

import 'crash_reporter.dart';

class FirebaseCrashReporter implements CrashReporter {
  FirebaseCrashReporter({FirebaseCrashlytics? crashlytics})
    : _crashlytics = crashlytics ?? FirebaseCrashlytics.instance;

  final FirebaseCrashlytics _crashlytics;

  @override
  Future<void> recordError(
    Object error,
    StackTrace? stack, {
    String? reason,
    bool fatal = false,
  }) {
    return _crashlytics.recordError(error, stack, reason: reason, fatal: fatal);
  }

  @override
  Future<void> log(String message) => _crashlytics.log(message);
}
