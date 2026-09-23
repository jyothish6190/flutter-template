import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_clean_architecture_template/core/error/failures.dart';
import 'package:flutter_clean_architecture_template/core/services/crash_reporter.dart';
import 'package:flutter_clean_architecture_template/core/services/logger_service.dart';

void main() {
  test('records server failures and skips network failures', () async {
    final recorded = <Object>[];
    final logger = LoggerService(
      LoggingCrashReporter(
        onRecord: (error, {reason, fatal = false}) => recorded.add(error),
      ),
    );

    logger.error('offline', const NetworkFailure('No internet connection'));
    logger.error('server', const ServerFailure('Internal server error'));
    await Future<void>.delayed(Duration.zero);

    expect(recorded, hasLength(1));
    expect(recorded.single, isA<ServerFailure>());
  });
}
