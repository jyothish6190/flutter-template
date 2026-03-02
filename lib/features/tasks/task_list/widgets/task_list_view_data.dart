import '../../../../../domain/entities/task.dart';
import '../../providers/task_provider.dart';

/// View data for task list presenter.
class TaskListViewData {
  const TaskListViewData({
    required this.filteredTasks,
    required this.isLoading,
    this.errorMessage,
    required this.filter,
    required this.sort,
  });
  final List<Task> filteredTasks;
  final bool isLoading;
  final String? errorMessage;
  final TaskFilter filter;
  final TaskSort sort;
}
