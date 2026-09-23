import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/core_providers.dart';
import '../../../data/adapters/task_rest_api.dart';
import '../../../data/datasources/task_api.dart';
import '../../../data/repositories_impl/task_repo_impl.dart';
import '../../../domain/repositories/task_repository.dart';

final taskApiProvider = Provider<TaskApi>((ref) {
  return TaskRestApi(
    ref.watch(networkClientProvider),
    ref.watch(loggerProvider),
  );
});

final taskRepositoryProvider = Provider<TaskRepository>((ref) {
  return TaskRepositoryImpl(ref.watch(taskApiProvider));
});
