import 'package:flutter/material.dart';
import '../../../../../core/design_system/design_system.dart';
import '../../../../../core/widgets/widgets.dart';

/// Dialog screen: owns the form controllers and due date.
class AddTaskDialog extends StatefulWidget {
  const AddTaskDialog({
    super.key,
    required this.onAdd,
    required this.onCancel,
  });

  final void Function(String title, String description, DateTime? dueDate)
  onAdd;
  final VoidCallback onCancel;

  @override
  State<AddTaskDialog> createState() => _AddTaskDialogState();
}

class _AddTaskDialogState extends State<AddTaskDialog> {
  late final TextEditingController _titleController;
  late final TextEditingController _descController;
  DateTime? _selectedDueDate;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController();
    _descController = TextEditingController();
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AddTaskDialogPresenter(
      titleController: _titleController,
      descriptionController: _descController,
      dueDate: _selectedDueDate,
      onDueDateSelected: (date) => setState(() => _selectedDueDate = date),
      onSubmit: () {
        if (_titleController.text.isEmpty) return;
        widget.onAdd(
          _titleController.text,
          _descController.text,
          _selectedDueDate,
        );
      },
      onCancel: widget.onCancel,
    );
  }
}

/// Presenter: renders the dialog from data owned by [AddTaskDialog].
class AddTaskDialogPresenter extends StatelessWidget {
  const AddTaskDialogPresenter({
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
      title: const Text('New Task'),
      content: Column(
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
      actions: [
        TextButton(onPressed: onCancel, child: const Text('Cancel')),
        AppButton(text: 'Add', type: AppButtonType.text, onPressed: onSubmit),
      ],
    );
  }
}
