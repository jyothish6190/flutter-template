import '../../core/network/network_client.dart';
import '../../core/services/app_logger.dart';
import '../datasources/note_api.dart';
import '../models/note_model.dart';

/// REST implementation of [NoteApi]. Uses JSON placeholder (or any REST backend).
class NoteRestApi implements NoteApi {
  final NetworkClient networkClient;
  final AppLogger logger;

  NoteRestApi(this.networkClient, this.logger);

  @override
  Future<List<NoteModel>> fetchNotes() async {
    final response = await networkClient.get(
      '/posts',
      queryParameters: {'_limit': 10},
    );
    return (response.data as List)
        .map((e) => NoteModel.fromJson(Map<String, dynamic>.from(e as Map)))
        .toList();
  }

  @override
  Future<NoteModel> createNote(
    String title,
    String content, {
    DateTime? date,
  }) async {
    await networkClient.post(
      '/posts',
      data: {'title': title, 'body': content, 'userId': 1},
    );
    return NoteModel(
      id: '${DateTime.now().millisecondsSinceEpoch}',
      title: title,
      content: content,
      createdAt: DateTime.now().millisecondsSinceEpoch,
      updatedAt: DateTime.now().millisecondsSinceEpoch,
      date: date?.millisecondsSinceEpoch,
    );
  }

  @override
  Future<NoteModel> updateNote(NoteModel note) async {
    await networkClient.put('/posts/${note.id}', data: note.toJson());
    return note;
  }

  @override
  Future<void> deleteNote(String noteId) async {
    await networkClient.delete('/posts/$noteId');
  }
}
