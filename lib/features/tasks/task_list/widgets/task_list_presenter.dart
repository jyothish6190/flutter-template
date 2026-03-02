import 'package:flutter/material.dart';
import '../../../../../core/design_system/design_system.dart';
import '../../../../../core/widgets/widgets.dart';
import '../../../../../domain/entities/task.dart';
import '../../providers/task_provider.dart';
import 'task_list_item.dart';
import 'task_list_view_data.dart';

/// Presenter: receives data and events; child widgets receive data and pass events up.
class TaskListPresenter extends StatelessWidget {
  const TaskListPresenter({
    super.key,
    required this.data,
    required this.onSortChanged,
    required this.onFilterChanged,
    required this.onTaskTap,
    required this.onToggleTask,
    required this.onDeleteTask,
    required this.onRetry,
    required this.onAddTask,
  });

  final TaskListViewData data;
  final void Function(TaskSort) onSortChanged;
  final void Function(TaskFilter) onFilterChanged;
  final void Function(Task task) onTaskTap;
  final void Function(String taskId) onToggleTask;
  final void Function(String taskId) onDeleteTask;
  final VoidCallback onRetry;
  final VoidCallback onAddTask;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Tasks'),
        automaticallyImplyLeading: false,
        actions: const [NotificationIcon()],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
            child: Row(
              children: [
                PopupMenuButton<TaskSort>(
                  icon: const Icon(Icons.sort),
                  tooltip: 'Sort Tasks',
                  onSelected: onSortChanged,
                  itemBuilder: (context) => [
                    const PopupMenuItem(
                      value: TaskSort.dateDesc,
                      child: Text('Newest First'),
                    ),
                    const PopupMenuItem(
                      value: TaskSort.dateAsc,
                      child: Text('Oldest First'),
                    ),
                    const PopupMenuItem(
                      value: TaskSort.titleAsc,
                      child: Text('Title A-Z'),
                    ),
                  ],
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        AppFilterChip(
                          label: 'All',
                          isSelected: data.filter == TaskFilter.all,
                          onSelected: () =>
                              onFilterChanged(TaskFilter.all),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        AppFilterChip(
                          label: 'Active',
                          isSelected: data.filter == TaskFilter.active,
                          onSelected: () =>
                              onFilterChanged(TaskFilter.active),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        AppFilterChip(
                          label: 'Completed',
                          isSelected: data.filter == TaskFilter.completed,
                          onSelected: () =>
                              onFilterChanged(TaskFilter.completed),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Expanded(
            child: data.isLoading
                ? const Center(child: CircularProgressIndicator())
                : data.errorMessage != null
                    ? ErrorView(
                        title: 'Oops!',
                        message: data.errorMessage!,
                        onRetry: onRetry,
                      )
                    : data.filteredTasks.isEmpty
                        ? const Center(child: Text('No tasks found.'))
                        : ListView.separated(
                            padding: const EdgeInsets.all(AppSpacing.md),
                            itemCount: data.filteredTasks.length,
                            separatorBuilder: (_, __) =>
                                const SizedBox(height: AppSpacing.sm),
                            itemBuilder: (context, index) {
                              final task = data.filteredTasks[index];
                              return TaskListItem(
                                task: task,
                                onTap: () => onTaskTap(task),
                                onToggle: () =>
                                    onToggleTask(task.id),
                                onDelete: () => onDeleteTask(task.id),
                              );
                            },
                          ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: onAddTask,
        child: const Icon(Icons.add),
      ),
    );
  }
}
