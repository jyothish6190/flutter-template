import '../../core/error/failures.dart';
import '../../core/error/result.dart';
import '../entities/task.dart';

abstract class TaskRepository {
  Future<Result<List<Task>, Failure>> getTasks();
  Future<Result<Task, Failure>> createTask(
    String title,
    String description, {
    DateTime? dueDate,
  });
  Future<Result<Task, Failure>> updateTask(Task task);
  Future<Result<Unit, Failure>> deleteTask(String taskId);
}
