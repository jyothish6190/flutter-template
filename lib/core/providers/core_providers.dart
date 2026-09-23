import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../network/interceptors/logger_interceptor.dart';
import '../network/network_client.dart';
import '../services/local_storage.dart';
import '../services/logger_service.dart';
import '../services/app_logger.dart';
import '../services/shared_preferences_storage.dart';

final loggerProvider = Provider<AppLogger>((ref) {
  return LoggerService.instance;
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
  return NetworkClient(
    baseUrl: NetworkConstants.baseUrl,
    loggerInterceptor: LoggerInterceptor(logger),
  );
});
