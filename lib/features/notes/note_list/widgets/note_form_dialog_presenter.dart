import 'package:flutter/material.dart';
import '../../../../../core/design_system/design_system.dart';
import '../../../../../core/widgets/widgets.dart';
import '../../../../../domain/entities/note.dart';

/// Dialog content presenter: receives note (optional) and events.
class NoteFormDialogPresenter extends StatefulWidget {
  const NoteFormDialogPresenter({
    super.key,
    this.existingNote,
    required this.onSave,
    required this.onCancel,
    this.onDelete,
  });

  final Note? existingNote;
  final void Function(
      String title, String content, DateTime? date) onSave;
  final VoidCallback onCancel;
  final VoidCallback? onDelete;

  @override
  State<NoteFormDialogPresenter> createState() =>
      _NoteFormDialogPresenterState();
}

class _NoteFormDialogPresenterState extends State<NoteFormDialogPresenter> {
  late final TextEditingController _titleController;
  late final TextEditingController _contentController;
  late DateTime? _selectedDate;

  @override
  void initState() {
    super.initState();
    _titleController =
        TextEditingController(text: widget.existingNote?.title ?? '');
    _contentController =
        TextEditingController(text: widget.existingNote?.content ?? '');
    _selectedDate = widget.existingNote?.date;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
          widget.existingNote == null ? 'New Note' : 'Edit Note'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AppTextField(
            name: 'title',
            label: 'Title',
            controller: _titleController,
          ),
          const SizedBox(height: AppSpacing.md),
          TextField(
            controller: _contentController,
            maxLines: 5,
            decoration: const InputDecoration(
              labelText: 'Content',
              border: OutlineInputBorder(),
              alignLabelWithHint: true,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          DatePickerField(
            selectedDate: _selectedDate,
            onDateSelected: (date) =>
                setState(() => _selectedDate = date),
            noDateLabel: 'No date',
          ),
        ],
      ),
      actions: [
        if (widget.onDelete != null)
          TextButton(
            onPressed: widget.onDelete,
            child: const Text(
              'Delete',
              style: TextStyle(color: AppColors.error),
            ),
          ),
        TextButton(
          onPressed: widget.onCancel,
          child: const Text('Cancel'),
        ),
        AppButton(
          text: 'Save',
          type: AppButtonType.text,
          onPressed: () {
            if (_titleController.text.isNotEmpty) {
              widget.onSave(
                _titleController.text,
                _contentController.text,
                _selectedDate,
              );
            }
          },
        ),
      ],
    );
  }
}
