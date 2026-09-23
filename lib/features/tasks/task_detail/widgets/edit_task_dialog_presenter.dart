import 'package:flutter/material.dart';
import '../../../../../core/design_system/design_system.dart';
import '../../../../../core/widgets/widgets.dart';
import '../../../../../domain/entities/task.dart';

/// Dialog screen: owns the edit form controllers and due date.
class EditTaskDialog extends StatefulWidget {
  const EditTaskDialog({
    super.key,
    required this.task,
    required this.onSave,
    required this.onCancel,
  });

  final Task task;
  final void Function(Task updatedTask) onSave;
  final VoidCallback onCancel;

  @override
  State<EditTaskDialog> createState() => _EditTaskDialogState();
}

class _EditTaskDialogState extends State<EditTaskDialog> {
  late final TextEditingController _titleController;
  late final TextEditingController _descController;
  late DateTime? _selectedDueDate;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.task.title);
    _descController = TextEditingController(text: widget.task.description);
    _selectedDueDate = widget.task.dueDate;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return EditTaskDialogPresenter(
      titleController: _titleController,
      descriptionController: _descController,
      dueDate: _selectedDueDate,
      onDueDateSelected: (date) => setState(() => _selectedDueDate = date),
      onSubmit: () {
        if (_titleController.text.isEmpty) return;
        widget.onSave(
          widget.task.copyWith(
            title: _titleController.text,
            description: _descController.text,
            dueDate: _selectedDueDate,
          ),
        );
      },
      onCancel: widget.onCancel,
    );
  }
}

/// Presenter: renders the dialog from data owned by [EditTaskDialog].
class EditTaskDialogPresenter extends StatelessWidget {
  const EditTaskDialogPresenter({
    super.key,
    required this.titleController,
    required this.descriptionController,
    required this.dueDate,
    required this.onDueDateSelected,
    required this.onSubmit,
    required this.onCancel,
  });

  final TextEditingController titleController;
  final TextEditingController descriptionController;
  final DateTime? dueDate;
  final ValueChanged<DateTime?> onDueDateSelected;
  final VoidCallback onSubmit;
  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Edit Task'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppTextField(
              name: 'title',
              label: 'Title',
              controller: titleController,
            ),
            const SizedBox(height: AppSpacing.md),
            AppTextField(
              name: 'desc',
              label: 'Description',
              controller: descriptionController,
            ),
            const SizedBox(height: AppSpacing.md),
            DatePickerField(
              selectedDate: dueDate,
              onDateSelected: onDueDateSelected,
              labelPrefix: 'Due',
              noDateLabel: 'No due date',
            ),
          ],
        ),
      ),
      actions: [
        TextButton(onPressed: onCancel, child: const Text('Cancel')),
        AppButton(text: 'Save', type: AppButtonType.text, onPressed: onSubmit),
      ],
    );
  }
}
