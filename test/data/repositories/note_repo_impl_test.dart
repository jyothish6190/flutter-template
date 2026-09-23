import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:flutter_clean_architecture_template/core/error/failures.dart';
import 'package:flutter_clean_architecture_template/core/error/result.dart';
import 'package:flutter_clean_architecture_template/data/datasources/note_api.dart';
import 'package:flutter_clean_architecture_template/data/models/note_model.dart';
import 'package:flutter_clean_architecture_template/data/repositories_impl/note_repo_impl.dart';
import 'package:flutter_clean_architecture_template/domain/entities/note.dart';

class MockNoteApi extends Mock implements NoteApi {}

void main() {
  late NoteRepositoryImpl repository;
  late MockNoteApi api;

  const model = NoteModel(
    id: '1',
    title: 'Note',
    content: 'Body',
    createdAt: 1,
    updatedAt: 1,
  );

  setUp(() {
    api = MockNoteApi();
    repository = NoteRepositoryImpl(api);
  });

  group('getNotes', () {
    test('returns Success of Note entities', () async {
      when(() => api.fetchNotes()).thenAnswer((_) async => [model]);

      final result = await repository.getNotes();

      expect(result, isA<Success<List<Note>, Failure>>());
      final notes = (result as Success<List<Note>, Failure>).value;
      expect(notes.single, isA<Note>());
      expect(notes.single, isNot(isA<NoteModel>()));
      expect(notes.single.id, '1');
    });

    test('returns Err when the API throws', () async {
      when(() => api.fetchNotes()).thenThrow(Exception('boom'));

      final result = await repository.getNotes();

      expect(result, isA<Err<List<Note>, Failure>>());
      final failure = (result as Err<List<Note>, Failure>).error;
      expect(failure, isA<ServerFailure>());
      expect(failure.message, 'Unexpected error');
    });
  });
}
