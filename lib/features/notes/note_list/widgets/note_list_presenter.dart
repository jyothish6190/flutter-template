import 'package:flutter/material.dart';
import '../../../../../core/design_system/design_system.dart';
import '../../../../../core/widgets/widgets.dart';
import '../../../../../domain/entities/note.dart';
import 'note_grid_item.dart';
import 'note_list_view_data.dart';

/// Presenter: receives data and events; child widgets receive data and pass events up.
class NoteListPresenter extends StatelessWidget {
  const NoteListPresenter({
    super.key,
    required this.data,
    required this.onRetry,
    required this.onNoteTap,
    required this.onAddNote,
  });

  final NoteListViewData data;
  final VoidCallback onRetry;
  final void Function(Note note) onNoteTap;
  final VoidCallback onAddNote;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Notes'),
        automaticallyImplyLeading: false,
        actions: const [NotificationIcon()],
      ),
      body: data.isLoading
          ? const Center(child: CircularProgressIndicator())
          : data.errorMessage != null
              ? ErrorView(
                  title: 'Oops!',
                  message: data.errorMessage!,
                  onRetry: onRetry,
                )
              : data.notes.isEmpty
                  ? const Center(child: Text('No notes yet. Add one!'))
                  : GridView.builder(
                      padding: const EdgeInsets.all(AppSpacing.md),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: AppSpacing.md,
                        mainAxisSpacing: AppSpacing.md,
                        childAspectRatio: 0.8,
                      ),
                      itemCount: data.notes.length,
                      itemBuilder: (context, index) {
                        final note = data.notes[index];
                        return NoteGridItem(
                          note: note,
                          onTap: () => onNoteTap(note),
                        );
                      },
                    ),
      floatingActionButton: FloatingActionButton(
        onPressed: onAddNote,
        child: const Icon(Icons.note_add),
      ),
    );
  }
}
