import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../config/app_environment.dart';
import '../network/interceptors/logger_interceptor.dart';
import '../network/network_client.dart';
import '../services/analytics_service.dart';
import '../services/app_logger.dart';
import '../services/crash_reporter.dart';
import '../services/local_storage.dart';
import '../services/logger_service.dart';
import '../services/shared_preferences_storage.dart';

final appEnvironmentProvider = Provider<AppEnvironment>((ref) {
  return AppEnvironment.current;
});

final crashReporterProvider = Provider<CrashReporter>((ref) {
  return LoggingCrashReporter();
});

final analyticsProvider = Provider<AnalyticsService>((ref) {
  return LoggingAnalyticsService();
});

final loggerProvider = Provider<AppLogger>((ref) {
  return LoggerService(ref.watch(crashReporterProvider));
});

/// Overridden in [main] after [SharedPreferences.getInstance].
final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw StateError(
    'sharedPreferencesProvider must be overridden in main() '
    'with SharedPreferences.getInstance().',
  );
});

final localStorageProvider = Provider<LocalStorage>((ref) {
  return SharedPreferencesStorage(ref.watch(sharedPreferencesProvider));
});

final networkClientProvider = Provider<NetworkClient>((ref) {
  final logger = ref.watch(loggerProvider);
  final environment = ref.watch(appEnvironmentProvider);
  return NetworkClient(
    baseUrl: environment.baseUrl,
    loggerInterceptor: LoggerInterceptor(logger),
  );
});
