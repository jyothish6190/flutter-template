import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/note.dart';

part 'note_model.freezed.dart';
part 'note_model.g.dart';

Map<String, dynamic> _normalizeNoteJson(Map<String, dynamic> json) {
  final now = DateTime.now().millisecondsSinceEpoch;
  return {
    'id': json['id']?.toString() ?? '',
    'title': json['title'] ?? '',
    'body': json['body'] ?? json['content'] ?? '',
    'createdAt': json['createdAt'] is int ? json['createdAt'] : now,
    'updatedAt': json['updatedAt'] is int ? json['updatedAt'] : now,
    'date': json['date'] is int ? json['date'] : null,
  };
}

@freezed
abstract class NoteModel with _$NoteModel {
  const NoteModel._();

  const factory NoteModel({
    required String id,
    required String title,
    @JsonKey(name: 'body') required String content,
    required int createdAt,
    required int updatedAt,
    int? date,
  }) = _NoteModel;

  factory NoteModel.fromJson(Map<String, dynamic> json) =>
      _$NoteModelFromJson(_normalizeNoteJson(json));

  factory NoteModel.fromEntity(Note note) {
    return NoteModel(
      id: note.id,
      title: note.title,
      content: note.content,
      createdAt: note.createdAt.millisecondsSinceEpoch,
      updatedAt: note.updatedAt.millisecondsSinceEpoch,
      date: note.date?.millisecondsSinceEpoch,
    );
  }

  Note toEntity() {
    return Note(
      id: id,
      title: title,
      content: content,
      createdAt: DateTime.fromMillisecondsSinceEpoch(createdAt),
      updatedAt: DateTime.fromMillisecondsSinceEpoch(updatedAt),
      date: date == null ? null : DateTime.fromMillisecondsSinceEpoch(date!),
    );
  }
}
