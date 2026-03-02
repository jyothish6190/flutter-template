import 'package:flutter/material.dart';
import '../../../../../core/design_system/design_system.dart';
import '../../../../../core/widgets/widgets.dart';
import '../../../../../domain/entities/task.dart';

/// Dialog content presenter: receives task and events.
class EditTaskDialogPresenter extends StatefulWidget {
  const EditTaskDialogPresenter({
    super.key,
    required this.task,
    required this.onSave,
    required this.onCancel,
  });

  final Task task;
  final void Function(Task updatedTask) onSave;
  final VoidCallback onCancel;

  @override
  State<EditTaskDialogPresenter> createState() =>
      _EditTaskDialogPresenterState();
}

class _EditTaskDialogPresenterState extends State<EditTaskDialogPresenter> {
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
    return AlertDialog(
      title: const Text('Edit Task'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppTextField(
              name: 'title',
              label: 'Title',
              controller: _titleController,
            ),
            const SizedBox(height: AppSpacing.md),
            AppTextField(
              name: 'desc',
              label: 'Description',
              controller: _descController,
            ),
            const SizedBox(height: AppSpacing.md),
            DatePickerField(
              selectedDate: _selectedDueDate,
              onDateSelected: (date) =>
                  setState(() => _selectedDueDate = date),
              labelPrefix: 'Due',
              noDateLabel: 'No due date',
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: widget.onCancel,
          child: const Text('Cancel'),
        ),
        AppButton(
          text: 'Save',
          type: AppButtonType.text,
          onPressed: () {
            if (_titleController.text.isNotEmpty) {
              widget.onSave(widget.task.copyWith(
                title: _titleController.text,
                description: _descController.text,
                dueDate: _selectedDueDate,
              ));
            }
          },
        ),
      ],
    );
  }
}
