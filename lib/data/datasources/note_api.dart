import '../models/note_model.dart';

/// Abstract API for remote note data. Implementations can be REST, mock, etc.
abstract class NoteApi {
  Future<List<NoteModel>> fetchNotes();
  Future<NoteModel> createNote(String title, String content, {DateTime? date});
  Future<NoteModel> updateNote(NoteModel note);
  Future<void> deleteNote(String noteId);
}
