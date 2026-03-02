import '../network/network_client.dart';
import '../network/interceptors/logger_interceptor.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/repositories/user_repository.dart';
import '../../data/datasources/user_api.dart';
import '../../data/adapters/user_rest_api.dart';
import '../../data/repositories_impl/user_repo_impl.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../data/datasources/auth_api.dart';
import '../../data/adapters/auth_rest_api.dart';
import '../../data/repositories_impl/auth_repo_impl.dart';
import '../../domain/repositories/task_repository.dart';
import '../../data/datasources/task_api.dart';
import '../../data/adapters/task_rest_api.dart';
import '../../data/repositories_impl/task_repo_impl.dart';
import '../../domain/repositories/note_repository.dart';
import '../../data/datasources/note_api.dart';
import '../../data/adapters/note_rest_api.dart';
import '../../data/repositories_impl/note_repo_impl.dart';
import '../services/database_service.dart';
import '../services/logger_service.dart';
import '../services/app_logger.dart';
import '../services/local_storage.dart';

// Service providers (abstract APIs + implementations)
final loggerProvider = Provider<AppLogger>((ref) {
  return LoggerService.instance;
});

final databaseProvider = Provider<LocalStorage>((ref) {
  return DatabaseService.instance;
});

final networkClientProvider = Provider<NetworkClient>((ref) {
  final logger = ref.watch(loggerProvider);
  return NetworkClient(
    baseUrl: NetworkConstants.baseUrl,
    loggerInterceptor: LoggerInterceptor(logger),
  );
});

// Remote API providers (abstract type, concrete implementation)
final taskApiProvider = Provider<TaskApi>((ref) {
  final networkClient = ref.watch(networkClientProvider);
  final logger = ref.watch(loggerProvider);
  return TaskRestApi(networkClient, logger);
});

final authApiProvider = Provider<AuthApi>((ref) {
  final networkClient = ref.watch(networkClientProvider);
  final logger = ref.watch(loggerProvider);
  return AuthRestApi(networkClient, logger);
});

final noteApiProvider = Provider<NoteApi>((ref) {
  final networkClient = ref.watch(networkClientProvider);
  final logger = ref.watch(loggerProvider);
  return NoteRestApi(networkClient, logger);
});

final userApiProvider = Provider<UserApi>((ref) {
  final storage = ref.watch(databaseProvider);
  final networkClient = ref.watch(networkClientProvider);
  return UserRestApi(storage, networkClient);
});

// Repository providers (depend on APIs)
final userRepositoryProvider = Provider<UserRepository>((ref) {
  final api = ref.watch(userApiProvider);
  return UserRepositoryImpl(api);
});

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final api = ref.watch(authApiProvider);
  return AuthRepositoryImpl(api);
});

final taskRepositoryProvider = Provider<TaskRepository>((ref) {
  final api = ref.watch(taskApiProvider);
  return TaskRepositoryImpl(api);
});

final noteRepositoryProvider = Provider<NoteRepository>((ref) {
  final api = ref.watch(noteApiProvider);
  return NoteRepositoryImpl(api);
});
