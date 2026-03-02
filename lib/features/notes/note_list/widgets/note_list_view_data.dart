import '../../../../../domain/entities/note.dart';

/// View data for note list presenter.
class NoteListViewData {
  const NoteListViewData({
    required this.notes,
    required this.isLoading,
    this.errorMessage,
  });
  final List<Note> notes;
  final bool isLoading;
  final String? errorMessage;
}
