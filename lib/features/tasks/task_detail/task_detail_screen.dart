import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/services/dialog_service.dart';
import '../../../../core/widgets/feedback/error_view.dart';
import '../../../../domain/entities/task.dart';
import '../providers/task_provider.dart';
import 'widgets/edit_task_dialog_presenter.dart';
import 'widgets/task_detail_presenter.dart';

/// Container: handles task state, edit/delete/toggle, dialogs, navigation.
class TaskDetailScreen extends ConsumerStatefulWidget {
  const TaskDetailScreen({super.key, required this.taskId});

  final String taskId;

  @override
  ConsumerState<TaskDetailScreen> createState() => _TaskDetailScreenState();
}

class _TaskDetailScreenState extends ConsumerState<TaskDetailScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      final tasks = ref.read(taskProvider).tasks;
      final loaded = tasks.any((task) => task.id == widget.taskId);
      if (!loaded) {
        ref.read(taskProvider.notifier).fetchTasks();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final taskState = ref.watch(taskProvider);
    final matches = taskState.tasks.where((task) => task.id == widget.taskId);
    if (matches.isEmpty) {
      return Scaffold(
        appBar: AppBar(),
        body:
            taskState.isLoading
                ? const Center(child: CircularProgressIndicator())
                : ErrorView(
                  title: 'Task unavailable',
                  message:
                      taskState.errorMessage ?? 'This task could not be found.',
                  onRetry: () => ref.read(taskProvider.notifier).fetchTasks(),
                ),
      );
    }

    final currentTask = matches.first;
    return TaskDetailPresenter(
      task: currentTask,
      onToggle:
          () => ref.read(taskProvider.notifier).toggleTask(currentTask.id),
      onEdit: () => _showEditDialog(context, ref, currentTask),
      onDelete: () => _showDeleteConfirmation(context, ref, currentTask),
    );
  }

  void _showEditDialog(BuildContext context, WidgetRef ref, Task task) {
    showDialog(
      context: context,
      builder:
          (ctx) => EditTaskDialogPresenter(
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
    BuildContext context,
    WidgetRef ref,
    Task task,
  ) async {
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
