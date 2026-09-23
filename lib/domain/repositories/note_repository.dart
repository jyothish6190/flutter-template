import '../../core/error/failures.dart';
import '../../core/error/result.dart';
import '../entities/note.dart';

abstract class NoteRepository {
  Future<Result<List<Note>, Failure>> getNotes();
  Future<Result<Note, Failure>> createNote(
    String title,
    String content, {
    DateTime? date,
  });
  Future<Result<Note, Failure>> updateNote(Note note);
  Future<Result<Unit, Failure>> deleteNote(String noteId);
}
