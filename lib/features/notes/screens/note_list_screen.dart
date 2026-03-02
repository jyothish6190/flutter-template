import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/design_system/design_system.dart';
import '../../../core/widgets/widgets.dart';
import '../providers/note_provider.dart';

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

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Notes'),
        automaticallyImplyLeading: false, 
        actions: const [
          NotificationIcon(),
        ],
      ),
      body: noteState.isLoading
          ? const Center(child: CircularProgressIndicator())
          : noteState.errorMessage != null
              ? ErrorView(
                  title: 'Oops!',
                  message: noteState.errorMessage!,
                  onRetry: () => ref.read(noteProvider.notifier).fetchNotes(),
                )
              : noteState.notes.isEmpty
                  ? const Center(child: Text('No notes yet. Add one!'))
                  : GridView.builder(
                      padding: const EdgeInsets.all(AppSpacing.md),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: AppSpacing.md,
                        mainAxisSpacing: AppSpacing.md,
                        childAspectRatio: 0.8,
                      ),
                      itemCount: noteState.notes.length,
                      itemBuilder: (context, index) {
                        final note = noteState.notes[index];
                        return GestureDetector(
                          key: ValueKey(note.id),
                          onTap: () {
                             // Handle Edit (Not implemented yet)
                             _showNoteDialog(context, existingNote: note);
                          },
                          child: Container(
                            padding: const EdgeInsets.all(AppSpacing.md),
                            decoration: BoxDecoration(
                              color: AppColors.surface,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: Colors.grey.shade200),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withAlpha(10),
                                  blurRadius: 4,
                                  offset: const Offset(0, 2),
                                )
                              ]
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  note.title,
                                  style: AppTypography.subtitle1,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: AppSpacing.sm),
                                Expanded(
                                  child: Text(
                                    note.content,
                                    style: AppTypography.body2.copyWith(color: Colors.grey.shade600),
                                    maxLines: 5,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                if (note.date != null) ...[
                                  const SizedBox(height: AppSpacing.sm),
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.calendar_today,
                                        size: 12,
                                        color: AppColors.primary,
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        '${note.date!.day}/${note.date!.month}/${note.date!.year}',
                                        style: TextStyle(
                                          fontSize: 11,
                                          color: Colors.grey.shade600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ],
                            ),
                          ),
                        );
                      },
                    ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showNoteDialog(context),
        child: const Icon(Icons.note_add),
      ),
    );
  }

  void _showNoteDialog(BuildContext context, {dynamic existingNote}) { 
     // dynamic used just to avoid import circular issues in snippet if any, but properly it's Note
     // Since we are in the file, we can import Note Entity. Note entity is already imported via providers.
    
    final titleController = TextEditingController(text: existingNote?.title ?? '');
    final contentController = TextEditingController(text: existingNote?.content ?? '');
    DateTime? selectedDate = existingNote?.date;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: Text(existingNote == null ? 'New Note' : 'Edit Note'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AppTextField(
                name: 'title',
                label: 'Title',
                controller: titleController,
              ),
              const SizedBox(height: AppSpacing.md),
              // Multi-line text field for content
               TextField(
                controller: contentController,
                maxLines: 5,
                decoration: const InputDecoration(
                  labelText: 'Content',
                  border: OutlineInputBorder(),
                  alignLabelWithHint: true,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              DatePickerField(
                selectedDate: selectedDate,
                onDateSelected: (date) {
                  setState(() {
                    selectedDate = date;
                  });
                },
                noDateLabel: 'No date',
              ),
            ],
          ),
          actions: [
            if (existingNote != null)
              TextButton(
                onPressed: () {
                   ref.read(noteProvider.notifier).deleteNote(existingNote.id);
                   Navigator.pop(ctx);
                },
                child: const Text('Delete', style: TextStyle(color: AppColors.error)),
              ),
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancel'),
            ),
            AppButton(
               text: 'Save',
               type: AppButtonType.text,
               onPressed: () {
                 if (titleController.text.isNotEmpty) {
                   if (existingNote == null) {
                      ref.read(noteProvider.notifier).addNote(
                        titleController.text, 
                        contentController.text,
                        date: selectedDate,
                      );
                   } else {
                      ref.read(noteProvider.notifier).updateNote(
                        existingNote.copyWith(
                          title: titleController.text,
                          content: contentController.text,
                          date: selectedDate,
                        )
                      );
                   }
                   Navigator.pop(ctx);
                 }
               },
            )
          ],
        ),
      ),
    );
  }
}
