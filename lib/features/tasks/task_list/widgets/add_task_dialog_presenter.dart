import 'package:flutter/material.dart';
import '../../../../../core/design_system/design_system.dart';
import '../../../../../core/widgets/widgets.dart';

/// Dialog content presenter: receives events from container; form state is local.
class AddTaskDialogPresenter extends StatefulWidget {
  const AddTaskDialogPresenter({
    super.key,
    required this.onAdd,
    required this.onCancel,
  });

  final void Function(
      String title, String description, DateTime? dueDate) onAdd;
  final VoidCallback onCancel;

  @override
  State<AddTaskDialogPresenter> createState() => _AddTaskDialogPresenterState();
}

class _AddTaskDialogPresenterState extends State<AddTaskDialogPresenter> {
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
    return AlertDialog(
      title: const Text('New Task'),
      content: Column(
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
      actions: [
        TextButton(
          onPressed: widget.onCancel,
          child: const Text('Cancel'),
        ),
        AppButton(
          text: 'Add',
          type: AppButtonType.text,
          onPressed: () {
            if (_titleController.text.isNotEmpty) {
              widget.onAdd(
                _titleController.text,
                _descController.text,
                _selectedDueDate,
              );
            }
          },
        ),
      ],
    );
  }
}
