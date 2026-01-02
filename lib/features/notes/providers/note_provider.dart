import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../domain/entities/note.dart';
import '../../../core/providers/app_providers.dart';
import '../../../core/services/logger_service.dart';

class NoteState {
  final bool isLoading;
  final String? errorMessage;
  final List<Note> notes;

  NoteState({
    this.isLoading = false,
    this.errorMessage,
    this.notes = const [],
  });

  NoteState copyWith({
    bool? isLoading,
    String? errorMessage,
    List<Note>? notes,
  }) {
    return NoteState(
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage, // Reset error
      notes: notes ?? this.notes,
    );
  }
}

class NoteNotifier extends Notifier<NoteState> {
  late final LoggerService _logger;

  @override
  NoteState build() {
    _logger = ref.watch(loggerProvider);
    return NoteState();
  }

  Future<void> fetchNotes() async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    try {
      final repo = ref.read(noteRepositoryProvider);
      final notes = await repo.getNotes();
      state = state.copyWith(isLoading: false, notes: notes);
    } catch (e, st) {
      _logger.error('Fetch notes failed', e, st);
      state = state.copyWith(isLoading: false, errorMessage: e.toString());
    }
  }

  Future<void> addNote(String title, String content, {DateTime? date}) async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    try {
      final repo = ref.read(noteRepositoryProvider);
      final newNote = await repo.createNote(title, content, date: date);
      state = state.copyWith(
        isLoading: false,
        notes: [newNote, ...state.notes],
      );
    } catch (e, st) {
      _logger.error('Add note failed', e, st);
      state = state.copyWith(isLoading: false, errorMessage: e.toString());
    }
  }

    Future<void> updateNote(Note note) async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    try {
      final repo = ref.read(noteRepositoryProvider);
      final updatedNote = await repo.updateNote(note);
      
      final updatedList = state.notes.map((n) => n.id == note.id ? updatedNote : n).toList();
      state = state.copyWith(isLoading: false, notes: updatedList);
    } catch (e, st) {
      _logger.error('Update note failed', e, st);
      state = state.copyWith(isLoading: false, errorMessage: e.toString());
    }
  }

  Future<void> deleteNote(String noteId) async {
    // Optimistic
    final previousList = state.notes;
    state = state.copyWith(
      notes: state.notes.where((n) => n.id != noteId).toList()
    );

    try {
      final repo = ref.read(noteRepositoryProvider);
      await repo.deleteNote(noteId);
    } catch (e, st) {
      _logger.error('Delete note failed', e, st);
      state = state.copyWith(notes: previousList, errorMessage: 'Failed to delete note');
    }
  }
}

final noteProvider = NotifierProvider<NoteNotifier, NoteState>(NoteNotifier.new);
