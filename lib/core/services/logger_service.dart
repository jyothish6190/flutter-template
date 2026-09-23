import 'dart:async';

import 'package:logging/logging.dart';

import '../error/failures.dart';
import 'app_logger.dart';
import 'crash_reporter.dart';

/// Console logger. [ServerFailure] and unexpected errors are forwarded to
/// [CrashReporter]; offline and cache failures stay local.
class LoggerService implements AppLogger {
  LoggerService(this._crashReporter) : _logger = Logger('App') {
    _ensureConsoleListener();
  }

  final CrashReporter _crashReporter;
  final Logger _logger;
  static bool _listening = false;

  static void _ensureConsoleListener() {
    if (_listening) return;
    _listening = true;
    Logger.root.level = Level.ALL;
    Logger.root.onRecord.listen((record) {
      // ignore: avoid_print
      print('${record.level.name}: ${record.time}: ${record.message}');
    });
  }

  @override
  void info(String message) => _logger.info(message);

  @override
  void warning(String message) => _logger.warning(message);

  @override
  void error(String message, [Object? error, StackTrace? stackTrace]) {
    _logger.severe(message, error, stackTrace);
    if (error == null || error is NetworkFailure || error is CacheFailure) {
      return;
    }
    unawaited(_crashReporter.recordError(error, stackTrace, reason: message));
  }
}
