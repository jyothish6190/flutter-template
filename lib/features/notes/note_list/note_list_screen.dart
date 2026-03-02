import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../domain/entities/note.dart';
import '../providers/note_provider.dart';
import 'widgets/note_form_dialog_presenter.dart';
import 'widgets/note_list_presenter.dart';
import 'widgets/note_list_view_data.dart';

/// Container: handles note state, fetch/CRUD, dialogs.
class NoteListScreen extends ConsumerStatefulWidget {
  const NoteListScreen({super.key});

  @override
  ConsumerState<NoteListScreen> createState() => _NoteListScreenState();
}

class _NoteListScreenState extends ConsumerState<NoteListScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => ref.read(noteProvider.notifier).fetchNotes());
  }

  @override
  Widget build(BuildContext context) {
    final noteState = ref.watch(noteProvider);
    final data = NoteListViewData(
      notes: noteState.notes,
      isLoading: noteState.isLoading,
      errorMessage: noteState.errorMessage,
    );

    return NoteListPresenter(
      data: data,
      onRetry: () => ref.read(noteProvider.notifier).fetchNotes(),
      onNoteTap: (note) => _showNoteDialog(context, existingNote: note),
      onAddNote: () => _showNoteDialog(context),
    );
  }

  void _showNoteDialog(BuildContext context, {Note? existingNote}) {
    showDialog(
      context: context,
      builder: (ctx) => NoteFormDialogPresenter(
        existingNote: existingNote,
        onSave: (title, content, date) {
          if (existingNote == null) {
            ref.read(noteProvider.notifier).addNote(
                  title,
                  content,
                  date: date,
                );
          } else {
            ref.read(noteProvider.notifier).updateNote(
                  existingNote.copyWith(
                    title: title,
                    content: content,
                    date: date,
                  ),
                );
          }
          Navigator.pop(ctx);
        },
        onDelete: existingNote != null
            ? () {
                ref.read(noteProvider.notifier).deleteNote(existingNote.id);
                Navigator.pop(ctx);
              }
            : null,
        onCancel: () => Navigator.pop(ctx),
      ),
    );
  }
}
