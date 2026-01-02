import '../../domain/entities/task.dart';

class TaskModel {
  final String id;
  final String title;
  final String description;
  final bool completed;
  final int createdAt;

  TaskModel({
    required this.id,
    required this.title,
    required this.description,
    required this.completed,
    required this.createdAt,
  });

  factory TaskModel.fromJson(Map<String, dynamic> json) {
    return TaskModel(
      id: json['id'].toString(),
      title: json['title'] ?? '',
      description: json['body'] ?? '', // Mapping body to description for jsonplaceholder
      completed: json['completed'] ?? false,
      createdAt: DateTime.now().millisecondsSinceEpoch, // Mock
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'body': description,
      'completed': completed,
    };
  }

  Task toEntity() {
    return Task(
      id: id,
      title: title,
      description: description,
      isCompleted: completed,
      createdAt: DateTime.fromMillisecondsSinceEpoch(createdAt),
    );
  }

  factory TaskModel.fromEntity(Task task) {
    return TaskModel(
      id: task.id,
      title: task.title,
      description: task.description,
      completed: task.isCompleted,
      createdAt: task.createdAt.millisecondsSinceEpoch,
    );
  }
}
