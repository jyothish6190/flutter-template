import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/services/dialog_service.dart';
import '../../../../domain/entities/task.dart';
import '../providers/task_provider.dart';
import 'widgets/edit_task_dialog_presenter.dart';
import 'widgets/task_detail_presenter.dart';

/// Container: handles task state, edit/delete/toggle, dialogs, navigation.
class TaskDetailScreen extends ConsumerWidget {
  const TaskDetailScreen({
    super.key,
    required this.task,
  });

  final Task task;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final taskState = ref.watch(taskProvider);
    final currentTask = taskState.tasks.firstWhere(
      (t) => t.id == task.id,
      orElse: () => task,
    );

    return TaskDetailPresenter(
      task: currentTask,
      onToggle: () => ref.read(taskProvider.notifier).toggleTask(currentTask.id),
      onEdit: () => _showEditDialog(context, ref, currentTask),
      onDelete: () => _showDeleteConfirmation(context, ref, currentTask),
    );
  }

  void _showEditDialog(
      BuildContext context, WidgetRef ref, Task task) {
    showDialog(
      context: context,
      builder: (ctx) => EditTaskDialogPresenter(
        task: task,
        onSave: (updatedTask) {
          ref.read(taskProvider.notifier).updateTask(updatedTask);
          Navigator.pop(ctx);
        },
        onCancel: () => Navigator.pop(ctx),
      ),
    );
  }

  Future<void> _showDeleteConfirmation(
      BuildContext context, WidgetRef ref, Task task) async {
    final confirmed = await DialogService.showConfirmation(
      context: context,
      title: 'Delete Task',
      message: 'Are you sure you want to delete "${task.title}"?',
      confirmText: 'Delete',
      isDangerous: true,
    );

    if (confirmed && context.mounted) {
      ref.read(taskProvider.notifier).deleteTask(task.id);
      context.pop();
    }
  }
}
