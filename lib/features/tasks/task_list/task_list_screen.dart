import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/router/app_router.dart';
import '../providers/task_provider.dart';
import 'widgets/add_task_dialog_presenter.dart';
import 'widgets/task_list_presenter.dart';
import 'widgets/task_list_view_data.dart';

/// Container: handles task state, fetch/set filter/sort/CRUD, navigation, dialogs.
class TaskListScreen extends ConsumerStatefulWidget {
  const TaskListScreen({super.key});

  @override
  ConsumerState<TaskListScreen> createState() => _TaskListScreenState();
}

class _TaskListScreenState extends ConsumerState<TaskListScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => ref.read(taskProvider.notifier).fetchTasks());
  }

  @override
  Widget build(BuildContext context) {
    final taskState = ref.watch(taskProvider);
    final data = TaskListViewData(
      filteredTasks: taskState.filteredTasks,
      isLoading: taskState.isLoading,
      errorMessage: taskState.errorMessage,
      filter: taskState.filter,
      sort: taskState.sort,
    );

    return TaskListPresenter(
      data: data,
      onSortChanged: (sort) => ref.read(taskProvider.notifier).setSort(sort),
      onFilterChanged: (filter) =>
          ref.read(taskProvider.notifier).setFilter(filter),
      onTaskTap: (task) {
        context.pushNamed(
          RouteNames.taskDetail,
          pathParameters: {'id': task.id},
          extra: task,
        );
      },
      onToggleTask: (id) => ref.read(taskProvider.notifier).toggleTask(id),
      onDeleteTask: (id) => ref.read(taskProvider.notifier).deleteTask(id),
      onRetry: () => ref.read(taskProvider.notifier).fetchTasks(),
      onAddTask: () => _showAddTaskDialog(context),
    );
  }

  void _showAddTaskDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AddTaskDialogPresenter(
        onAdd: (title, description, dueDate) {
          ref.read(taskProvider.notifier).addTask(
                title,
                description,
                dueDate: dueDate,
              );
          Navigator.pop(ctx);
        },
        onCancel: () => Navigator.pop(ctx),
      ),
    );
  }
}
