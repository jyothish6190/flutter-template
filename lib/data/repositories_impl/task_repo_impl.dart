import '../../domain/entities/task.dart';
import '../../domain/repositories/task_repository.dart';
import '../datasources/task_api.dart';
import '../models/task_model.dart';
import '../../core/network/network_exception_handler.dart';

class TaskRepositoryImpl implements TaskRepository {
  final TaskApi taskApi;

  TaskRepositoryImpl(this.taskApi);

  @override
  Future<List<Task>> getTasks() async {
    try {
      final models = await taskApi.fetchTasks();
      return models.map((e) => e.toEntity()).toList();
    } catch (e) {
      throw NetworkExceptionHandler.handle(e);
    }
  }

  @override
  Future<Task> createTask(String title, String description, {DateTime? dueDate}) async {
     try {
      final model = await taskApi.createTask(title, description, dueDate: dueDate);
      return model.toEntity();
    } catch (e) {
      throw NetworkExceptionHandler.handle(e);
    }
  }

  @override
  Future<Task> updateTask(Task task) async {
     try {
      final model = TaskModel.fromEntity(task);
      final updated = await taskApi.updateTask(model);
      return updated.toEntity();
    } catch (e) {
      throw NetworkExceptionHandler.handle(e);
    }
  }

  @override
  Future<void> deleteTask(String taskId) async {
     try {
      await taskApi.deleteTask(taskId);
    } catch (e) {
      throw NetworkExceptionHandler.handle(e);
    }
  }
}
