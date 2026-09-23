import '../../core/error/failures.dart';
import '../../core/error/result.dart';
import '../../domain/entities/task.dart';
import '../../domain/repositories/task_repository.dart';
import '../datasources/task_api.dart';
import '../models/task_model.dart';
import 'repository_guard.dart';

class TaskRepositoryImpl implements TaskRepository {
  final TaskApi taskApi;

  TaskRepositoryImpl(this.taskApi);

  @override
  Future<Result<List<Task>, Failure>> getTasks() {
    return guard(() async {
      final models = await taskApi.fetchTasks();
      return models.map((model) => model.toEntity()).toList();
    });
  }

  @override
  Future<Result<Task, Failure>> createTask(
    String title,
    String description, {
    DateTime? dueDate,
  }) {
    return guard(() async {
      final model = await taskApi.createTask(
        title,
        description,
        dueDate: dueDate,
      );
      return model.toEntity();
    });
  }

  @override
  Future<Result<Task, Failure>> updateTask(Task task) {
    return guard(() async {
      final updated = await taskApi.updateTask(TaskModel.fromEntity(task));
      return updated.toEntity();
    });
  }

  @override
  Future<Result<Unit, Failure>> deleteTask(String taskId) {
    return guardUnit(() => taskApi.deleteTask(taskId));
  }
}
