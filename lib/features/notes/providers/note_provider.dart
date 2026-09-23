import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/error/failures.dart';
import '../../../core/error/result.dart';
import '../../../core/providers/core_providers.dart';
import '../../../core/services/analytics_service.dart';
import '../../../core/services/app_logger.dart';
import '../../../domain/entities/note.dart';
import 'note_data_providers.dart';

class NoteState {
  final bool isLoading;
  final String? errorMessage;
  final List<Note> notes;

  NoteState({this.isLoading = false, this.errorMessage, this.notes = const []});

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
  late final AppLogger _logger;
  late final AnalyticsService _analytics;

  @override
  NoteState build() {
    _logger = ref.watch(loggerProvider);
    _analytics = ref.watch(analyticsProvider);
    return NoteState();
  }

  void _log(String name, {Map<String, Object>? parameters}) {
    unawaited(_analytics.logEvent(name, parameters: parameters));
  }

  void _logFailure(String event, String message, Failure error) {
    _logger.error(message, error);
    _log(event, parameters: {'reason': error.runtimeType.toString()});
  }

  Future<void> fetchNotes() async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    final result = await ref.read(noteRepositoryProvider).getNotes();
    switch (result) {
      case Success(:final value):
        state = state.copyWith(isLoading: false, notes: value);
        _log('fetch_notes');
      case Err(:final error):
        _logFailure('fetch_notes_failed', 'Fetch notes failed', error);
        state = state.copyWith(isLoading: false, errorMessage: error.message);
    }
  }

  Future<void> addNote(String title, String content, {DateTime? date}) async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    final result = await ref
        .read(noteRepositoryProvider)
        .createNote(title, content, date: date);
    switch (result) {
      case Success(:final value):
        state = state.copyWith(
          isLoading: false,
          notes: [value, ...state.notes],
        );
        _log('add_note', parameters: {'note_id': value.id});
      case Err(:final error):
        _logFailure('add_note_failed', 'Add note failed', error);
        state = state.copyWith(isLoading: false, errorMessage: error.message);
    }
  }

  Future<void> updateNote(Note note) async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    final result = await ref.read(noteRepositoryProvider).updateNote(note);
    switch (result) {
      case Success(:final value):
        final updatedList =
            state.notes.map((n) => n.id == note.id ? value : n).toList();
        state = state.copyWith(isLoading: false, notes: updatedList);
        _log('update_note', parameters: {'note_id': value.id});
      case Err(:final error):
        _logFailure('update_note_failed', 'Update note failed', error);
        state = state.copyWith(isLoading: false, errorMessage: error.message);
    }
  }

  Future<void> deleteNote(String noteId) async {
    final previousList = state.notes;
    state = state.copyWith(
      notes: state.notes.where((n) => n.id != noteId).toList(),
    );

    final result = await ref.read(noteRepositoryProvider).deleteNote(noteId);
    switch (result) {
      case Success():
        _log('delete_note', parameters: {'note_id': noteId});
      case Err(:final error):
        _logFailure('delete_note_failed', 'Delete note failed', error);
        state = state.copyWith(
          notes: previousList,
          errorMessage: error.message,
        );
    }
  }
}

final noteProvider = NotifierProvider<NoteNotifier, NoteState>(
  NoteNotifier.new,
);
