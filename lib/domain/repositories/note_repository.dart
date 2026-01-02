import '../entities/note.dart';

abstract class NoteRepository {
  Future<List<Note>> getNotes();
  Future<Note> createNote(String title, String content, {DateTime? date});
  Future<Note> updateNote(Note note);
  Future<void> deleteNote(String noteId);
}
