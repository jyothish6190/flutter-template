// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TaskModel _$TaskModelFromJson(Map<String, dynamic> json) => _TaskModel(
  id: json['id'] as String,
  title: json['title'] as String,
  description: json['body'] as String,
  isCompleted: json['completed'] as bool? ?? false,
  createdAt: (json['createdAt'] as num).toInt(),
  dueDate: (json['dueDate'] as num?)?.toInt(),
);

Map<String, dynamic> _$TaskModelToJson(_TaskModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'body': instance.description,
      'completed': instance.isCompleted,
      'createdAt': instance.createdAt,
      if (instance.dueDate case final value?) 'dueDate': value,
    };
