import '../network/network_client.dart';
import '../network/interceptors/logger_interceptor.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/repositories/user_repository.dart';
import '../../data/datasources/user_remote_ds.dart';
import '../../data/repositories_impl/user_repo_impl.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../data/datasources/auth_remote_ds.dart';
import '../../data/repositories_impl/auth_repo_impl.dart';
import '../services/database_service.dart';
import '../services/logger_service.dart';

// Service Providers
final loggerProvider = Provider<LoggerService>((ref) {
  return LoggerService.instance;
});

final databaseProvider = Provider<DatabaseService>((ref) {
  return DatabaseService.instance;
});

final networkClientProvider = Provider<NetworkClient>((ref) {
  final logger = ref.watch(loggerProvider);
  return NetworkClient(
    baseUrl: NetworkConstants.baseUrl,
    loggerInterceptor: LoggerInterceptor(logger),
  );
});

// Data Source Providers
final userDataSourceProvider = Provider<UserRemoteDataSource>((ref) {
  final database = ref.watch(databaseProvider);
  final networkClient = ref.watch(networkClientProvider);
  return UserRemoteDataSource(database, networkClient);
});

final authDataSourceProvider = Provider<AuthRemoteDataSource>((ref) {
  final networkClient = ref.watch(networkClientProvider);
  final logger = ref.watch(loggerProvider);
  return AuthRemoteDataSource(networkClient, logger);
});

// Repository Providers
final userRepositoryProvider = Provider<UserRepository>((ref) {
  final dataSource = ref.watch(userDataSourceProvider);
  return UserRepositoryImpl(dataSource);
});

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final dataSource = ref.watch(authDataSourceProvider);
  return AuthRepositoryImpl(dataSource);
});
