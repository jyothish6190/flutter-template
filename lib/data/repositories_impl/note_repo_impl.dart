import '../../core/error/failures.dart';
import '../../core/error/result.dart';
import '../../domain/entities/note.dart';
import '../../domain/repositories/note_repository.dart';
import '../datasources/note_api.dart';
import '../models/note_model.dart';
import 'repository_guard.dart';

class NoteRepositoryImpl implements NoteRepository {
  final NoteApi noteApi;

  NoteRepositoryImpl(this.noteApi);

  @override
  Future<Result<List<Note>, Failure>> getNotes() {
    return guard(() async {
      final models = await noteApi.fetchNotes();
      return models.map((model) => model.toEntity()).toList();
    });
  }

  @override
  Future<Result<Note, Failure>> createNote(
    String title,
    String content, {
    DateTime? date,
  }) {
    return guard(() async {
      final model = await noteApi.createNote(title, content, date: date);
      return model.toEntity();
    });
  }

  @override
  Future<Result<Note, Failure>> updateNote(Note note) {
    return guard(() async {
      final updated = await noteApi.updateNote(NoteModel.fromEntity(note));
      return updated.toEntity();
    });
  }

  @override
  Future<Result<Unit, Failure>> deleteNote(String noteId) {
    return guardUnit(() => noteApi.deleteNote(noteId));
  }
}
