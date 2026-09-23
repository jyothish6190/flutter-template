/// Infrastructure providers, plus re-exports of each feature's data providers.
///
/// Add a feature by declaring its providers under `features/<name>/providers/`
/// and exporting that file here. Notifiers should import their feature file
/// directly so this barrel does not become an import cycle.
///
/// `riverpod_generator` is not wired up: the release that matches Riverpod 3
/// needs `build` 3.x, and `json_serializable` only supports that on Dart 3.8+.
/// This project is on Dart 3.7.2, so providers stay handwritten. Models use
/// `freezed` and `json_serializable`, which do resolve on this SDK.
export 'core_providers.dart';
export '../../features/auth/providers/auth_data_providers.dart';
export '../../features/auth/providers/user_data_providers.dart';
export '../../features/notes/providers/note_data_providers.dart';
export '../../features/tasks/providers/task_data_providers.dart';
