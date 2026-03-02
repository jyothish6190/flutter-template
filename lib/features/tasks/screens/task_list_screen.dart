import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/design_system/design_system.dart';
import '../../../core/widgets/widgets.dart';
import '../providers/task_provider.dart';
import 'package:go_router/go_router.dart';
import '../../../core/router/app_router.dart';
import '../../../core/utils/date_formatter.dart';

class TaskListScreen extends ConsumerStatefulWidget {
  const TaskListScreen({super.key});

  @override
  ConsumerState<TaskListScreen> createState() => _TaskListScreenState();
}

class _TaskListScreenState extends ConsumerState<TaskListScreen> {
  @override
  void initState() {
    super.initState();
    // Fetch tasks on init
    Future.microtask(() => ref.read(taskProvider.notifier).fetchTasks());
  }

  @override
  Widget build(BuildContext context) {
    final taskState = ref.watch(taskProvider);
    final filteredTasks = taskState.filteredTasks; // Use derived properties

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Tasks'),
        automaticallyImplyLeading: false,
        actions: const [
           NotificationIcon(),
        ],
      ),
      body: Column(
        children: [
          // Sort and Filters
           Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
            child: Row(
              children: [
                PopupMenuButton<TaskSort>(
                  icon: const Icon(Icons.sort),
                  tooltip: 'Sort Tasks',
                  onSelected: (sort) => ref.read(taskProvider.notifier).setSort(sort),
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
                        _FilterChip(
                          label: 'All', 
                          isSelected: taskState.filter == TaskFilter.all,
                          onSelected: () => ref.read(taskProvider.notifier).setFilter(TaskFilter.all),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        _FilterChip(
                          label: 'Active', 
                          isSelected: taskState.filter == TaskFilter.active,
                          onSelected: () => ref.read(taskProvider.notifier).setFilter(TaskFilter.active),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        _FilterChip(
                          label: 'Completed', 
                          isSelected: taskState.filter == TaskFilter.completed,
                          onSelected: () => ref.read(taskProvider.notifier).setFilter(TaskFilter.completed),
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
            child: taskState.isLoading
              ? const Center(child: CircularProgressIndicator())
              : taskState.errorMessage != null
                  ? ErrorView(
                      title: 'Oops!',
                      message: taskState.errorMessage!,
                      onRetry: () => ref.read(taskProvider.notifier).fetchTasks(),
                    )
                  : filteredTasks.isEmpty // Check filtered tasks
                      ? const Center(child: Text('No tasks found.'))
                      : ListView.separated(
                          padding: const EdgeInsets.all(AppSpacing.md),
                          itemCount: filteredTasks.length, // Use filtered tasks count
                          separatorBuilder: (_, __) => const SizedBox(height: AppSpacing.sm),
                          itemBuilder: (context, index) {
                            final task = filteredTasks[index]; // Use filtered task
                            return Dismissible( // Swipe to delete
                              key: ValueKey(task.id),
                              direction: DismissDirection.endToStart,
                              background: Container(
                                color: AppColors.error,
                                alignment: Alignment.centerRight,
                                padding: const EdgeInsets.only(right: AppSpacing.md),
                                child: const Icon(Icons.delete, color: Colors.white),
                              ),
                              onDismissed: (_) {
                                ref.read(taskProvider.notifier).deleteTask(task.id);
                              },
                              child: Card(
                                elevation: 0,
                                color: AppColors.surface,
                                shape: RoundedRectangleBorder(
                                  side: BorderSide(color: Colors.grey.shade200),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: InkWell(
                                  onTap: () {
                                    context.pushNamed(
                                      RouteNames.taskDetail,
                                      pathParameters: {'id': task.id},
                                      extra: task,
                                    );
                                  },
                                  borderRadius: BorderRadius.circular(8),
                                  child: ListTile(
                                  leading: Checkbox(
                                    value: task.isCompleted,
                                    onChanged: (_) {
                                      ref.read(taskProvider.notifier).toggleTask(task.id);
                                    },
                                  ),
                                  title: Text(
                                    task.title,
                                    style: task.isCompleted
                                        ? const TextStyle(
                                            decoration: TextDecoration.lineThrough,
                                            color: Colors.grey,
                                          )
                                        : null,
                                  ),
                                  subtitle: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      if (task.description.isNotEmpty)
                                        Text(task.description),
                                      if (task.dueDate != null) ...[
                                        const SizedBox(height: 4),
                                        Row(
                                          children: [
                                            Icon(
                                              Icons.calendar_today,
                                              size: 14,
                                              color: DateFormatter.isOverdue(task.dueDate!) 
                                                  ? AppColors.error 
                                                  : AppColors.primary,
                                            ),
                                            const SizedBox(width: 4),
                                            Text(
                                              DateFormatter.formatSmart(task.dueDate!),
                                              style: TextStyle(
                                                fontSize: 12,
                                                color: DateFormatter.isOverdue(task.dueDate!)
 
                                                    ? AppColors.error 
                                                    : Colors.grey.shade700,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ],
                                  ),
                                  // Removed delete button in favor of swipe
                                ),
                              ),
                            ),
                            );
                          },
                        ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddTaskDialog(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showAddTaskDialog(BuildContext context) {
    final titleController = TextEditingController();
    final descController = TextEditingController();
    DateTime? selectedDueDate;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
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
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancel'),
            ),
            AppButton(
               text: 'Add',
               type: AppButtonType.text,
               onPressed: () {
                 if (titleController.text.isNotEmpty) {
                   ref.read(taskProvider.notifier).addTask(
                     titleController.text, 
                     descController.text,
                     dueDate: selectedDueDate,
                   );
                   Navigator.pop(ctx);
                 }
               },
            )
           ],
        ),
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onSelected;

  const _FilterChip({
    required this.label,
    required this.isSelected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return FilterChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (_) => onSelected(),
      selectedColor: AppColors.primary.withAlpha(50),
      checkmarkColor: AppColors.primary,
      labelStyle: TextStyle(
        color: isSelected ? AppColors.primary : Colors.black,
        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
      ),
    );
  }
}
