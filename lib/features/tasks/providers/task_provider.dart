import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../domain/entities/task.dart';
import '../../../core/providers/app_providers.dart';
import '../../../core/services/logger_service.dart';

class TaskState {
  final bool isLoading;
  final String? errorMessage;
  final List<Task> tasks;
  final TaskFilter filter;
  final TaskSort sort;

  TaskState({
    this.isLoading = false,
    this.errorMessage,
    this.tasks = const [],
    this.filter = TaskFilter.all,
    this.sort = TaskSort.dateDesc,
  });

  // Derived getter for filtered/sorted tasks
  List<Task> get filteredTasks {
    var filtered = tasks;
    if (filter == TaskFilter.active) {
      filtered = tasks.where((t) => !t.isCompleted).toList();
    } else if (filter == TaskFilter.completed) {
      filtered = tasks.where((t) => t.isCompleted).toList();
    }

    filtered.sort((a, b) {
      switch (sort) {
        case TaskSort.dateDesc:
          return b.createdAt.compareTo(a.createdAt);
        case TaskSort.dateAsc:
          return a.createdAt.compareTo(b.createdAt);
        case TaskSort.titleAsc:
          return a.title.compareTo(b.title);
      }
    });
    return filtered;
  }

  TaskState copyWith({
    bool? isLoading,
    String? errorMessage,
    List<Task>? tasks,
    TaskFilter? filter,
    TaskSort? sort,
  }) {
    return TaskState(
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage, // Reset error
      tasks: tasks ?? this.tasks,
      filter: filter ?? this.filter,
      sort: sort ?? this.sort,
    );
  }
}

enum TaskFilter { all, active, completed }
enum TaskSort { dateDesc, dateAsc, titleAsc }

class TaskNotifier extends Notifier<TaskState> {
  late final LoggerService _logger;

  @override
  TaskState build() {
    _logger = ref.watch(loggerProvider);
    return TaskState();
  }

  Future<void> fetchTasks() async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    try {
      final repo = ref.read(taskRepositoryProvider);
      final tasks = await repo.getTasks();
      state = state.copyWith(isLoading: false, tasks: tasks);
    } catch (e, st) {
      _logger.error('Fetch tasks failed', e, st);
      state = state.copyWith(isLoading: false, errorMessage: e.toString());
    }
  }

  Future<void> addTask(String title, String description, {DateTime? dueDate}) async {
    _logger.info("Adding task $title");
    state = state.copyWith(isLoading: true, errorMessage: null);
    try {
      final repo = ref.read(taskRepositoryProvider);
      // Hack: Passing description + date string to mock repo just so it might stick? 
      // No, better to update repo interface properly.
      // I will assume repo.createTask will be updated to accept dueDate
      final newTask = await repo.createTask(title, description, dueDate: dueDate);
      state = state.copyWith(
        isLoading: false,
        tasks: [...state.tasks, newTask],
      );
    } catch (e, st) {
      _logger.error('Add task failed', e, st);
      state = state.copyWith(isLoading: false, errorMessage: e.toString());
    }
  }

  Future<void> toggleTask(String taskId) async {
    final taskIndex = state.tasks.indexWhere((t) => t.id == taskId);
    if (taskIndex == -1) return;

    final task = state.tasks[taskIndex];
    final updatedTask = task.copyWith(isCompleted: !task.isCompleted);
    
    // Optimistic update
    final updatedList = List<Task>.from(state.tasks)..[taskIndex] = updatedTask;
    state = state.copyWith(tasks: updatedList);

    try {
       final repo = ref.read(taskRepositoryProvider);
       await repo.updateTask(updatedTask);
    } catch (e, st) {
      _logger.error('Toggle task failed', e, st);
      // Revert on failure
      final revertedList = List<Task>.from(state.tasks)..[taskIndex] = task;
      state = state.copyWith(tasks: revertedList, errorMessage: 'Failed to update task');
    }
  }

  Future<void> updateTask(Task task) async {
    final taskIndex = state.tasks.indexWhere((t) => t.id == task.id);
    if (taskIndex == -1) return;

    final previousTask = state.tasks[taskIndex];
    
    // Optimistic update
    final updatedList = List<Task>.from(state.tasks)..[taskIndex] = task;
    state = state.copyWith(tasks: updatedList);

    try {
      final repo = ref.read(taskRepositoryProvider);
      await repo.updateTask(task);
    } catch (e, st) {
      _logger.error('Update task failed', e, st);
      // Revert on failure
      final revertedList = List<Task>.from(state.tasks)..[taskIndex] = previousTask;
      state = state.copyWith(tasks: revertedList, errorMessage: 'Failed to update task');
    }
  }

  Future<void> deleteTask(String taskId) async {
    // Optimistic update
    final previousList = state.tasks;
    state = state.copyWith(
      tasks: state.tasks.where((t) => t.id != taskId).toList()
    );

    try {
      final repo = ref.read(taskRepositoryProvider);
      await repo.deleteTask(taskId);
    } catch (e, st) {
      _logger.error('Delete task failed', e, st);
      // Revert
      state = state.copyWith(tasks: previousList, errorMessage: 'Failed to delete task');
    }
  }

  void setFilter(TaskFilter filter) {
    state = state.copyWith(filter: filter);
  }

  void setSort(TaskSort sort) {
    state = state.copyWith(sort: sort);
  }
}

final taskProvider = NotifierProvider<TaskNotifier, TaskState>(TaskNotifier.new);
