import '../../core/network/network_client.dart';
import '../../core/services/app_logger.dart';
import '../datasources/task_api.dart';
import '../models/task_model.dart';

/// REST implementation of [TaskApi]. Uses JSON placeholder (or any REST backend).
class TaskRestApi implements TaskApi {
  final NetworkClient networkClient;
  final AppLogger logger;

  TaskRestApi(this.networkClient, this.logger);

  @override
  Future<List<TaskModel>> fetchTasks() async {
    final response = await networkClient.get(
      '/todos',
      queryParameters: {'_limit': 10},
    );
    return (response.data as List)
        .map((e) => TaskModel.fromJson(Map<String, dynamic>.from(e as Map)))
        .toList();
  }

  @override
  Future<TaskModel> createTask(
    String title,
    String description, {
    DateTime? dueDate,
  }) async {
    await networkClient.post(
      '/todos',
      data: {
        'title': title,
        'body': description,
        'completed': false,
        'userId': 1,
      },
    );
    return TaskModel(
      id: '${DateTime.now().millisecondsSinceEpoch}',
      title: title,
      description: description,
      isCompleted: false,
      createdAt: DateTime.now().millisecondsSinceEpoch,
      dueDate: dueDate?.millisecondsSinceEpoch,
    );
  }

  @override
  Future<TaskModel> updateTask(TaskModel task) async {
    await networkClient.put('/todos/${task.id}', data: task.toJson());
    return task;
  }

  @override
  Future<void> deleteTask(String taskId) async {
    await networkClient.delete('/todos/$taskId');
  }
}
