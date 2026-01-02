import '../../domain/entities/task.dart';
import '../../domain/repositories/task_repository.dart';
import '../datasources/task_remote_ds.dart';
import '../models/task_model.dart';
import '../../core/network/network_exception_handler.dart';

class TaskRepositoryImpl implements TaskRepository {
  final TaskRemoteDataSource remoteDataSource;

  TaskRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<Task>> getTasks() async {
    try {
      final models = await remoteDataSource.fetchTasks();
      return models.map((e) => e.toEntity()).toList();
    } catch (e) {
      throw NetworkExceptionHandler.handle(e);
    }
  }

  @override
  Future<Task> createTask(String title, String description, {DateTime? dueDate}) async {
     try {
      final model = await remoteDataSource.createTask(title, description, dueDate: dueDate);
      return model.toEntity();
    } catch (e) {
      throw NetworkExceptionHandler.handle(e);
    }
  }

  @override
  Future<Task> updateTask(Task task) async {
     try {
      final model = TaskModel.fromEntity(task);
      final updated = await remoteDataSource.updateTask(model);
      return updated.toEntity();
    } catch (e) {
      throw NetworkExceptionHandler.handle(e);
    }
  }

  @override
  Future<void> deleteTask(String taskId) async {
     try {
      await remoteDataSource.deleteTask(taskId);
    } catch (e) {
      throw NetworkExceptionHandler.handle(e);
    }
  }
}
