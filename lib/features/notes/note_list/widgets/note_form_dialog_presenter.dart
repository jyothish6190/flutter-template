import 'package:flutter/material.dart';
import '../../../../../core/design_system/design_system.dart';
import '../../../../../core/widgets/widgets.dart';
import '../../../../../domain/entities/note.dart';

/// Dialog screen: owns the note form controllers and date.
class NoteFormDialog extends StatefulWidget {
  const NoteFormDialog({
    super.key,
    this.existingNote,
    required this.onSave,
    required this.onCancel,
    this.onDelete,
  });

  final Note? existingNote;
  final void Function(String title, String content, DateTime? date) onSave;
  final VoidCallback onCancel;
  final VoidCallback? onDelete;

  @override
  State<NoteFormDialog> createState() => _NoteFormDialogState();
}

class _NoteFormDialogState extends State<NoteFormDialog> {
  late final TextEditingController _titleController;
  late final TextEditingController _contentController;
  late DateTime? _selectedDate;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(
      text: widget.existingNote?.title ?? '',
    );
    _contentController = TextEditingController(
      text: widget.existingNote?.content ?? '',
    );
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
    return NoteFormDialogPresenter(
      isEditing: widget.existingNote != null,
      titleController: _titleController,
      contentController: _contentController,
      date: _selectedDate,
      onDateSelected: (date) => setState(() => _selectedDate = date),
      onSubmit: () {
        if (_titleController.text.isEmpty) return;
        widget.onSave(
          _titleController.text,
          _contentController.text,
          _selectedDate,
        );
      },
      onCancel: widget.onCancel,
      onDelete: widget.onDelete,
    );
  }
}

/// Presenter: renders the dialog from data owned by [NoteFormDialog].
class NoteFormDialogPresenter extends StatelessWidget {
  const NoteFormDialogPresenter({
    super.key,
    required this.isEditing,
    required this.titleController,
    required this.contentController,
    required this.date,
    required this.onDateSelected,
    required this.onSubmit,
    required this.onCancel,
    this.onDelete,
  });

  final bool isEditing;
  final TextEditingController titleController;
  final TextEditingController contentController;
  final DateTime? date;
  final ValueChanged<DateTime?> onDateSelected;
  final VoidCallback onSubmit;
  final VoidCallback onCancel;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(isEditing ? 'Edit Note' : 'New Note'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AppTextField(name: 'title', label: 'Title', controller: titleController),
          const SizedBox(height: AppSpacing.md),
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
            selectedDate: date,
            onDateSelected: onDateSelected,
            noDateLabel: 'No date',
          ),
        ],
      ),
      actions: [
        if (onDelete != null)
          TextButton(
            onPressed: onDelete,
            child: const Text(
              'Delete',
              style: TextStyle(color: AppColors.error),
            ),
          ),
        TextButton(onPressed: onCancel, child: const Text('Cancel')),
        AppButton(text: 'Save', type: AppButtonType.text, onPressed: onSubmit),
      ],
    );
  }
}
