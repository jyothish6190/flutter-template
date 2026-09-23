import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/task.dart';

part 'task_model.freezed.dart';
part 'task_model.g.dart';

Map<String, dynamic> _normalizeTaskJson(Map<String, dynamic> json) {
  return {
    'id': json['id']?.toString() ?? '',
    'title': json['title'] ?? '',
    'body': json['body'] ?? json['description'] ?? '',
    'completed': json['completed'] == true || json['isCompleted'] == true,
    'createdAt':
        json['createdAt'] is int
            ? json['createdAt']
            : DateTime.now().millisecondsSinceEpoch,
    'dueDate': json['dueDate'] is int ? json['dueDate'] : null,
  };
}

@freezed
abstract class TaskModel with _$TaskModel {
  const TaskModel._();

  const factory TaskModel({
    required String id,
    required String title,
    @JsonKey(name: 'body') required String description,
    @JsonKey(name: 'completed') @Default(false) bool isCompleted,
    required int createdAt,
    int? dueDate,
  }) = _TaskModel;

  factory TaskModel.fromJson(Map<String, dynamic> json) =>
      _$TaskModelFromJson(_normalizeTaskJson(json));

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

  Task toEntity() {
    return Task(
      id: id,
      title: title,
      description: description,
      isCompleted: isCompleted,
      createdAt: DateTime.fromMillisecondsSinceEpoch(createdAt),
      dueDate:
          dueDate == null
              ? null
              : DateTime.fromMillisecondsSinceEpoch(dueDate!),
    );
  }
}
