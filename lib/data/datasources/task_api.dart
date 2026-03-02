import '../models/task_model.dart';

/// Abstract API for remote task data. Implementations can be REST, mock, etc.
abstract class TaskApi {
  Future<List<TaskModel>> fetchTasks();
  Future<TaskModel> createTask(String title, String description, {DateTime? dueDate});
  Future<TaskModel> updateTask(TaskModel task);
  Future<void> deleteTask(String taskId);
}
