import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/core_providers.dart';
import '../../../data/adapters/user_rest_api.dart';
import '../../../data/datasources/user_api.dart';
import '../../../data/repositories_impl/user_repo_impl.dart';
import '../../../domain/repositories/user_repository.dart';

final userApiProvider = Provider<UserApi>((ref) {
  return UserRestApi(
    ref.watch(localStorageProvider),
    ref.watch(networkClientProvider),
  );
});

final userRepositoryProvider = Provider<UserRepository>((ref) {
  return UserRepositoryImpl(ref.watch(userApiProvider));
});
