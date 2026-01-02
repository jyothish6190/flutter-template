import '../../core/network/network_client.dart';
import '../../core/services/logger_service.dart';
import '../models/note_model.dart';

class NoteRemoteDataSource {
  final NetworkClient networkClient;
  final LoggerService logger;

  NoteRemoteDataSource(this.networkClient, this.logger);

  Future<List<NoteModel>> fetchNotes() async {
    // using jsonplaceholder /posts endpoint for notes mock
    final response = await networkClient.get('/posts', queryParameters: {'_limit': 10});
    return (response.data as List)
        .map((e) => NoteModel.fromJson(e))
        .toList();
  }

  Future<NoteModel> createNote(String title, String content, {DateTime? date}) async {
    await networkClient.post(
      '/posts',
      data: {
        'title': title,
        'body': content,
        'userId': 1,
      },
    );
    // Mock response
    return NoteModel(
        id: '${DateTime.now().millisecondsSinceEpoch}',
        title: title,
        content: content,
        createdAt: DateTime.now().millisecondsSinceEpoch,
        updatedAt: DateTime.now().millisecondsSinceEpoch,
        date: date?.millisecondsSinceEpoch,
    );
  }

  Future<NoteModel> updateNote(NoteModel note) async {
    await networkClient.put(
      '/posts/${note.id}',
      data: note.toJson(),
    );
    return note;
  }

  Future<void> deleteNote(String noteId) async {
    await networkClient.delete('/posts/$noteId');
  }
}
