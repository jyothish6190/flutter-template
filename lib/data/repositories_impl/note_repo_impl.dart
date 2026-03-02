import '../../domain/entities/note.dart';
import '../../domain/repositories/note_repository.dart';
import '../datasources/note_api.dart';
import '../models/note_model.dart';
import '../../core/network/network_exception_handler.dart';

class NoteRepositoryImpl implements NoteRepository {
  final NoteApi noteApi;

  NoteRepositoryImpl(this.noteApi);

  @override
  Future<List<Note>> getNotes() async {
    try {
      final models = await noteApi.fetchNotes();
      return models.map((e) => e.toEntity()).toList();
    } catch (e) {
      throw NetworkExceptionHandler.handle(e);
    }
  }

  @override
  Future<Note> createNote(String title, String content, {DateTime? date}) async {
     try {
      final model = await noteApi.createNote(title, content, date: date);
      return model.toEntity();
    } catch (e) {
      throw NetworkExceptionHandler.handle(e);
    }
  }

  @override
  Future<Note> updateNote(Note note) async {
     try {
      final model = NoteModel.fromEntity(note);
      final updated = await noteApi.updateNote(model);
      return updated.toEntity();
    } catch (e) {
      throw NetworkExceptionHandler.handle(e);
    }
  }

  @override
  Future<void> deleteNote(String noteId) async {
     try {
      await noteApi.deleteNote(noteId);
    } catch (e) {
      throw NetworkExceptionHandler.handle(e);
    }
  }
}
