import 'package:flutter_clean_architecture_template/domain/entities/task.dart';

class TaskModel {
  final String id;
  final String title;
  final String description;
  final bool isCompleted;
  final int createdAt;
  final int? dueDate;

  TaskModel({
    required this.id,
    required this.title,
    required this.description,
    required this.isCompleted,
    required this.createdAt,
    this.dueDate,
  });

  factory TaskModel.fromJson(Map<String, dynamic> json) {
    return TaskModel(
      id: json['id'].toString(),
      title: json['title'] ?? '',
      description: json['body'] ?? '', // Mapping body to description for jsonplaceholder
      isCompleted: json['completed'] ?? false,
      createdAt: DateTime.now().millisecondsSinceEpoch,
      dueDate: json['dueDate'], // Assuming backend would return this
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'body': description,
      'completed': isCompleted,
      'dueDate': dueDate,
    };
  }

  Task toEntity() {
    return Task(
      id: id,
      title: title,
      description: description,
      isCompleted: isCompleted,
      createdAt: DateTime.fromMillisecondsSinceEpoch(createdAt),
      dueDate: dueDate != null ? DateTime.fromMillisecondsSinceEpoch(dueDate!) : null,
    );
  }

  factory TaskModel.fromEntity(Task task) {
    return TaskModel(
      id: task.id,
      title: task.title,
      description: task.description,
      isCompleted: task.isCompleted,
      createdAt: task.createdAt.millisecondsSinceEpoch,
      dueDate: task.dueDate?.millisecondsSinceEpoch,
    );
  }
}
