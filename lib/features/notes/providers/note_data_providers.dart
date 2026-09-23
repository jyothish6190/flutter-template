import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/core_providers.dart';
import '../../../data/adapters/note_rest_api.dart';
import '../../../data/datasources/note_api.dart';
import '../../../data/repositories_impl/note_repo_impl.dart';
import '../../../domain/repositories/note_repository.dart';

final noteApiProvider = Provider<NoteApi>((ref) {
  return NoteRestApi(
    ref.watch(networkClientProvider),
    ref.watch(loggerProvider),
  );
});

final noteRepositoryProvider = Provider<NoteRepository>((ref) {
  return NoteRepositoryImpl(ref.watch(noteApiProvider));
});
