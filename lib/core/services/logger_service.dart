import 'package:logging/logging.dart';

class LoggerService {
  static final LoggerService _instance = LoggerService._internal();
  static LoggerService get instance => _instance;
  late final Logger _logger;

  LoggerService._internal() {
    _logger = Logger('App');
    Logger.root.level = Level.ALL;
    Logger.root.onRecord.listen((record) {
      // In production, you might want to send this to a remote logging service
      // ignore: avoid_print
      print('${record.level.name}: ${record.time}: ${record.message}');
    });
  }

  void info(String message) => _logger.info(message);
  void warning(String message) => _logger.warning(message);
  void error(String message, [Object? error, StackTrace? stackTrace]) =>
      _logger.severe(message, error, stackTrace);
}
