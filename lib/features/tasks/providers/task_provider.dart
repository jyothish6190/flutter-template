import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/error/failures.dart';
import '../../../core/error/result.dart';
import '../../../core/providers/core_providers.dart';
import '../../../core/services/analytics_service.dart';
import '../../../core/services/app_logger.dart';
import '../../../domain/entities/task.dart';
import 'task_data_providers.dart';

class TaskState {
  final bool isLoading;
  final String? errorMessage;
  final List<Task> tasks;
  final TaskFilter filter;
  final TaskSort sort;
  final List<Task> _cachedFilteredTasks;

  TaskState._({
    required this.isLoading,
    required this.errorMessage,
    required this.tasks,
    required this.filter,
    required this.sort,
    required List<Task> cachedFilteredTasks,
  }) : _cachedFilteredTasks = cachedFilteredTasks;

  // Factory constructor to compute filtered tasks once
  factory TaskState({
    bool isLoading = false,
    String? errorMessage,
    List<Task> tasks = const [],
    TaskFilter filter = TaskFilter.all,
    TaskSort sort = TaskSort.dateDesc,
  }) {
    return TaskState._(
      isLoading: isLoading,
      errorMessage: errorMessage,
      tasks: tasks,
      filter: filter,
      sort: sort,
      cachedFilteredTasks: _computeFilteredTasks(tasks, filter, sort),
    );
  }

  // Optimized getter - returns pre-computed list
  List<Task> get filteredTasks => _cachedFilteredTasks;

  // Static method to compute filtered and sorted tasks
  static List<Task> _computeFilteredTasks(
    List<Task> tasks,
    TaskFilter filter,
    TaskSort sort,
  ) {
    // Filter
    List<Task> filtered;
    if (filter == TaskFilter.active) {
      filtered = tasks.where((t) => !t.isCompleted).toList();
    } else if (filter == TaskFilter.completed) {
      filtered = tasks.where((t) => t.isCompleted).toList();
    } else {
      filtered = List<Task>.from(tasks);
    }

    // Sort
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

    return List.unmodifiable(filtered); // Prevent external modifications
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
      errorMessage: errorMessage,
      tasks: tasks ?? this.tasks,
      filter: filter ?? this.filter,
      sort: sort ?? this.sort,
    );
  }
}

enum TaskFilter { all, active, completed }

enum TaskSort { dateDesc, dateAsc, titleAsc }

class TaskNotifier extends Notifier<TaskState> {
  late final AppLogger _logger;
  late final AnalyticsService _analytics;

  @override
  TaskState build() {
    _logger = ref.watch(loggerProvider);
    _analytics = ref.watch(analyticsProvider);
    return TaskState();
  }

  void _log(String name, {Map<String, Object>? parameters}) {
    unawaited(_analytics.logEvent(name, parameters: parameters));
  }

  void _logFailure(String event, String message, Failure error) {
    _logger.error(message, error);
    _log(event, parameters: {'reason': error.runtimeType.toString()});
  }

  Future<void> fetchTasks() async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    final result = await ref.read(taskRepositoryProvider).getTasks();
    switch (result) {
      case Success(:final value):
        state = state.copyWith(isLoading: false, tasks: value);
        _log('fetch_tasks');
      case Err(:final error):
        _logFailure('fetch_tasks_failed', 'Fetch tasks failed', error);
        state = state.copyWith(isLoading: false, errorMessage: error.message);
    }
  }

  Future<void> addTask(
    String title,
    String description, {
    DateTime? dueDate,
  }) async {
    _logger.info("Adding task $title");
    state = state.copyWith(isLoading: true, errorMessage: null);
    final result = await ref
        .read(taskRepositoryProvider)
        .createTask(title, description, dueDate: dueDate);
    switch (result) {
      case Success(:final value):
        state = state.copyWith(
          isLoading: false,
          tasks: [...state.tasks, value],
        );
        _log('add_task', parameters: {'task_id': value.id});
      case Err(:final error):
        _logFailure('add_task_failed', 'Add task failed', error);
        state = state.copyWith(isLoading: false, errorMessage: error.message);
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

    final result = await ref
        .read(taskRepositoryProvider)
        .updateTask(updatedTask);
    switch (result) {
      case Success():
        _log('toggle_task', parameters: {'task_id': taskId});
      case Err(:final error):
        _logFailure('toggle_task_failed', 'Toggle task failed', error);
        final revertedList = List<Task>.from(state.tasks)..[taskIndex] = task;
        state = state.copyWith(
          tasks: revertedList,
          errorMessage: error.message,
        );
    }
  }

  Future<void> updateTask(Task task) async {
    final taskIndex = state.tasks.indexWhere((t) => t.id == task.id);
    if (taskIndex == -1) return;

    final previousTask = state.tasks[taskIndex];

    // Optimistic update
    final updatedList = List<Task>.from(state.tasks)..[taskIndex] = task;
    state = state.copyWith(tasks: updatedList);

    final result = await ref.read(taskRepositoryProvider).updateTask(task);
    switch (result) {
      case Success():
        _log('update_task', parameters: {'task_id': task.id});
      case Err(:final error):
        _logFailure('update_task_failed', 'Update task failed', error);
        final revertedList = List<Task>.from(state.tasks)
          ..[taskIndex] = previousTask;
        state = state.copyWith(
          tasks: revertedList,
          errorMessage: error.message,
        );
    }
  }

  Future<void> deleteTask(String taskId) async {
    // Optimistic update
    final previousList = state.tasks;
    state = state.copyWith(
      tasks: state.tasks.where((t) => t.id != taskId).toList(),
    );

    final result = await ref.read(taskRepositoryProvider).deleteTask(taskId);
    switch (result) {
      case Success():
        _log('delete_task', parameters: {'task_id': taskId});
      case Err(:final error):
        _logFailure('delete_task_failed', 'Delete task failed', error);
        state = state.copyWith(
          tasks: previousList,
          errorMessage: error.message,
        );
    }
  }

  void setFilter(TaskFilter filter) {
    state = state.copyWith(filter: filter);
  }

  void setSort(TaskSort sort) {
    state = state.copyWith(sort: sort);
  }
}

final taskProvider = NotifierProvider<TaskNotifier, TaskState>(
  TaskNotifier.new,
);
