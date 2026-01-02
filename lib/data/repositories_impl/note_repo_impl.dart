import '../../domain/entities/note.dart';
import '../../domain/repositories/note_repository.dart';
import '../datasources/note_remote_ds.dart';
import '../models/note_model.dart';
import '../../core/network/network_exception_handler.dart';

class NoteRepositoryImpl implements NoteRepository {
  final NoteRemoteDataSource remoteDataSource;

  NoteRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<Note>> getNotes() async {
    try {
      final models = await remoteDataSource.fetchNotes();
      return models.map((e) => e.toEntity()).toList();
    } catch (e) {
      throw NetworkExceptionHandler.handle(e);
    }
  }

  @override
  Future<Note> createNote(String title, String content, {DateTime? date}) async {
     try {
      final model = await remoteDataSource.createNote(title, content, date: date);
      return model.toEntity();
    } catch (e) {
      throw NetworkExceptionHandler.handle(e);
    }
  }

  @override
  Future<Note> updateNote(Note note) async {
     try {
      final model = NoteModel.fromEntity(note);
      final updated = await remoteDataSource.updateNote(model);
      return updated.toEntity();
    } catch (e) {
      throw NetworkExceptionHandler.handle(e);
    }
  }

  @override
  Future<void> deleteNote(String noteId) async {
     try {
      await remoteDataSource.deleteNote(noteId);
    } catch (e) {
      throw NetworkExceptionHandler.handle(e);
    }
  }
}
