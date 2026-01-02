import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../core/design_system/design_system.dart';
import '../../../core/widgets/widgets.dart';
import '../../../domain/entities/task.dart';
import '../providers/task_provider.dart';
import '../../../core/utils/date_formatter.dart';
import '../../../core/services/dialog_service.dart';

class TaskDetailScreen extends ConsumerStatefulWidget {
  final Task task;

  const TaskDetailScreen({
    super.key,
    required this.task,
  });

  @override
  ConsumerState<TaskDetailScreen> createState() => _TaskDetailScreenState();
}

class _TaskDetailScreenState extends ConsumerState<TaskDetailScreen> {
  @override
  Widget build(BuildContext context) {
    // Get the latest task state in case it was updated
    final taskState = ref.watch(taskProvider);
    final currentTask = taskState.tasks.firstWhere(
      (t) => t.id == widget.task.id,
      orElse: () => widget.task,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Task Details'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () => _showEditDialog(context, currentTask),
          ),
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () => _showDeleteConfirmation(context, currentTask),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Status Card
            StatusCard(
              isCompleted: currentTask.isCompleted,
              completedText: 'Completed',
              activeText: 'Active',
              completedSubtext: 'This task has been completed',
              activeSubtext: 'This task is still active',
              onToggle: (_) {
                ref.read(taskProvider.notifier).toggleTask(currentTask.id);
              },
            ),
            
            const SizedBox(height: AppSpacing.xl),
            
            // Title Section
            const SectionLabel('Title'),
            const SizedBox(height: AppSpacing.sm),
            Text(
              currentTask.title,
              style: AppTypography.h2,
            ),
            
            const SizedBox(height: AppSpacing.xl),
            
            // Description Section
            const SectionLabel('Description'),
            const SizedBox(height: AppSpacing.sm),
            Text(
              currentTask.description.isNotEmpty
                  ? currentTask.description
                  : 'No description provided',
              style: AppTypography.body1.copyWith(
                color: currentTask.description.isEmpty
                    ? Colors.grey
                    : Colors.black,
                fontStyle: currentTask.description.isEmpty
                    ? FontStyle.italic
                    : FontStyle.normal,
              ),
            ),
            
            const SizedBox(height: AppSpacing.xl),
            
            // Due Date Section
            const SectionLabel('Due Date'),
            const SizedBox(height: AppSpacing.sm),
            if (currentTask.dueDate != null)
              DateBadge(
                date: currentTask.dueDate!,
                isOverdue: DateFormatter.isOverdue(currentTask.dueDate!),
                showOverdue: true,
              )
            else
              const Text(
                'No due date set',
                style: TextStyle(
                  color: Colors.grey,
                  fontStyle: FontStyle.italic,
                ),
              ),
            
            const SizedBox(height: AppSpacing.xl),
            
            // Created Date Section
            const SectionLabel('Created'),
            const SizedBox(height: AppSpacing.sm),
            Row(
              children: [
                const Icon(Icons.access_time, size: 16, color: Colors.grey),
                const SizedBox(width: AppSpacing.xs),
                Text(
                  DateFormat('MMM d, yyyy • hh:mm a').format(currentTask.createdAt),
                  style: const TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showEditDialog(BuildContext context, Task task) {
    final titleController = TextEditingController(text: task.title);
    final descController = TextEditingController(text: task.description);
    DateTime? selectedDueDate = task.dueDate;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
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
                  controller: descController,
                ),
                const SizedBox(height: AppSpacing.md),
                DatePickerField(
                  selectedDate: selectedDueDate,
                  onDateSelected: (date) {
                    setState(() {
                      selectedDueDate = date;
                    });
                  },
                  labelPrefix: 'Due',
                  noDateLabel: 'No due date',
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancel'),
            ),
            AppButton(
              text: 'Save',
              type: AppButtonType.text,
              onPressed: () {
                if (titleController.text.isNotEmpty) {
                  final updatedTask = task.copyWith(
                    title: titleController.text,
                    description: descController.text,
                    dueDate: selectedDueDate,
                  );
                  ref.read(taskProvider.notifier).updateTask(updatedTask);
                  Navigator.pop(ctx);
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showDeleteConfirmation(BuildContext context, Task task) async {
    final confirmed = await DialogService.showConfirmation(
      context: context,
      title: 'Delete Task',
      message: 'Are you sure you want to delete "${task.title}"?',
      confirmText: 'Delete',
      isDangerous: true,
    );

    if (confirmed && context.mounted) {
      ref.read(taskProvider.notifier).deleteTask(task.id);
      context.pop(); // Go back to list
    }
  }
}
