import '../../core/network/network_client.dart';
import '../../core/services/logger_service.dart';
import '../models/task_model.dart';

class TaskRemoteDataSource {
  final NetworkClient networkClient;
  final LoggerService logger;

  TaskRemoteDataSource(this.networkClient, this.logger);

  Future<List<TaskModel>> fetchTasks() async {
    // using jsonplaceholder /todos endpoint for demo
    final response = await networkClient.get('/todos', queryParameters: {'_limit': 10});
    return (response.data as List)
        .map((e) => TaskModel.fromJson(e))
        .toList();
  }

  Future<TaskModel> createTask(String title, String description, {DateTime? dueDate}) async {
    final response = await networkClient.post(
      '/todos',
      data: {
        'title': title,
        'body': description,
        'completed': false,
        'userId': 1,
      },
    );
    // Jsonplaceholder just returns id 201
    return TaskModel(
        id: '${DateTime.now().millisecondsSinceEpoch}', // Generate Mock ID
        title: title,
        description: description,
        isCompleted: false,
        createdAt: DateTime.now().millisecondsSinceEpoch,
        dueDate: dueDate?.millisecondsSinceEpoch,
    );
  }

  Future<TaskModel> updateTask(TaskModel task) async {
    await networkClient.put(
      '/todos/${task.id}',
      data: task.toJson(),
    );
    return task;
  }

  Future<void> deleteTask(String taskId) async {
    await networkClient.delete('/todos/$taskId');
  }
}
