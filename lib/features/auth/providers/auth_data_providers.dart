import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/core_providers.dart';
import '../../../data/adapters/auth_rest_api.dart';
import '../../../data/datasources/auth_api.dart';
import '../../../data/repositories_impl/auth_repo_impl.dart';
import '../../../domain/repositories/auth_repository.dart';

final authApiProvider = Provider<AuthApi>((ref) {
  return AuthRestApi(
    ref.watch(networkClientProvider),
    ref.watch(loggerProvider),
  );
});

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepositoryImpl(ref.watch(authApiProvider));
});
